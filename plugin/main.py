import asyncio
import glob
import hashlib
import json
import os
import re
import shutil
import ssl
import tempfile
import time
import urllib.error
import urllib.parse
import urllib.request
import zipfile

try:
    import decky
except ImportError:  # lets the backend run outside Decky for testing
    import logging
    import types

    decky = types.SimpleNamespace(
        logger=logging.getLogger("buklasu-addons"),
        DECKY_USER_HOME=os.environ.get("CPE_HOME", os.path.expanduser("~")),
        DECKY_HOME=os.environ.get("CPE_DECKY_HOME", "/tmp/bla/homebrew"),
        DECKY_PLUGIN_DIR=os.path.dirname(os.path.abspath(__file__)),
        DECKY_PLUGIN_SETTINGS_DIR=os.environ.get("CPE_SETTINGS", "/tmp/bla/settings"),
        DECKY_PLUGIN_RUNTIME_DIR=os.environ.get("CPE_RUNTIME", "/tmp/bla/runtime"),
    )

STORE_REPO = "buklasu/BukLasu-Addons"
CATALOG_URL = "https://raw.githubusercontent.com/" + STORE_REPO + "/main/catalog.json"
# Private addons: this repo holds its own catalog.json and the releases. It is read
# with the token the user saves on the Deck. The token goes to api.github.com only: to this
# repo, and to the lists of versions of BukLasu's public repos, because GitHub allows
# 60 questions an hour without a token and 5000 with one.
PRIVATE_REPO = "buklasu/BukLasu-Private"
PRIVATE_API = "https://api.github.com/repos/" + PRIVATE_REPO
PRIVATE_UPLOADS = "https://uploads.github.com/repos/" + PRIVATE_REPO
PUBLIC_API = "https://api.github.com/repos/buklasu/"
USER_AGENT = "BukLasu-Addons-Decky"
CACHE_SECONDS = 90
_cache = {}
_limited = {}  # "key" or "open": when GitHub answers again
_stale = {}  # what is shown from the last good check: its time and why


# ---------------------------------------------------------------------------
# Helpers: HTTP, settings, folders
# ---------------------------------------------------------------------------

def _ssl_context():
    for cafile in ("/etc/ssl/certs/ca-certificates.crt", "/etc/ssl/cert.pem"):
        if os.path.exists(cafile):
            return ssl.create_default_context(cafile=cafile)
    return ssl.create_default_context()


def _http_get(url, accept="application/vnd.github+json", timeout=30):
    req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT, "Accept": accept})
    with urllib.request.urlopen(req, timeout=timeout, context=_ssl_context()) as resp:
        return resp.read()


class RateLimited(RuntimeError):
    def __init__(self, until):
        super().__init__("GitHub na chwilę ograniczył sprawdzanie. Spróbuj po " +
                         time.strftime("%H:%M", time.localtime(until + 60)))


def _limit_end(e):
    """When GitHub answers again, if this error is its limit of questions; else None."""
    if e.code not in (403, 429):
        return None
    try:
        if e.headers.get("Retry-After"):
            return time.time() + int(e.headers["Retry-After"])
        if e.headers.get("X-RateLimit-Remaining") == "0":
            return int(e.headers["X-RateLimit-Reset"])
    except (KeyError, ValueError):
        pass
    if e.code == 429 or "rate limit" in str(e.reason).lower():
        return time.time() + 600
    return None


def _ask(who, open_url):
    """Nobody asks again before the limit ends."""
    if _limited.get(who, 0) > time.time():
        raise RateLimited(_limited[who])
    try:
        return open_url()
    except urllib.error.HTTPError as e:
        until = _limit_end(e)
        if until is None:
            raise
        _limited[who] = until
        raise RateLimited(until) from None


def _public_api_get(url):
    """A public repo's API: with the saved token when there is one, else without."""
    token = _load_settings().get("private_token")
    if token and url.lower().startswith(PUBLIC_API):
        req = urllib.request.Request(url, headers={"User-Agent": USER_AGENT, "Accept": "application/vnd.github+json"})
        req.add_unredirected_header("Authorization", "Bearer " + token)

        def read():
            with urllib.request.urlopen(req, timeout=30, context=_ssl_context()) as resp:
                return resp.read()
        try:
            return _ask("key", read)
        except urllib.error.HTTPError as e:
            if e.code not in (401, 403, 404):
                raise
            decky.logger.warning("The token does not work for %s (%s), asking without it", url, e.code)
    return _ask("open", lambda: _http_get(url))


def _private_get(url, accept="application/vnd.github+json", timeout=30, token=None, data=None, ctype=None,
                 size=None):
    """Call the private repo's API with the saved token (POST when data is given)."""
    if url != PRIVATE_API and not url.startswith((PRIVATE_API + "/", PRIVATE_UPLOADS + "/")):
        raise RuntimeError("Klucz działa tylko dla prywatnego repo")
    token = token or _load_settings().get("private_token")
    if not token:
        raise RuntimeError("Brak klucza do prywatnych addonów")
    req = urllib.request.Request(url, data=data, headers={"User-Agent": USER_AGENT, "Accept": accept})
    if data is not None:
        req.add_header("Content-Type", ctype or "application/json")
        if size is not None:
            req.add_header("Content-Length", str(size))
    # Unredirected: downloads redirect to another host, which must not get the token.
    req.add_unredirected_header("Authorization", "Bearer " + token)

    def read():
        with urllib.request.urlopen(req, timeout=timeout, context=_ssl_context()) as resp:
            return resp.read()
    try:
        return _ask("key", read)
    except urllib.error.HTTPError as e:
        if e.code == 401:
            raise RuntimeError("Klucz jest zły albo wygasł") from None
        if e.code == 404 and url.endswith("/contents/catalog.json"):
            return b'{"addons": []}'  # no private addons yet
        if e.code in (403, 404):
            raise RuntimeError("Klucz nie ma dostępu albo brakuje pliku w " + PRIVATE_REPO +
                               (". Do wysyłania klucz musi mieć Contents: Read and write" if data is not None else "")
                               ) from None
        if e.code == 422 and data is not None:
            raise RuntimeError("GitHub odrzucił wysyłkę. Repo " + PRIVATE_REPO + " musi mieć plik README") from None
        raise


def _cached(key, fn):
    hit = _cache.get(key)
    if hit and time.time() - hit[0] < CACHE_SECONDS:
        return hit[1]
    value = fn()
    _cache[key] = (time.time(), value)
    return value


def _remembered(key, fn):
    """Like _cached, and when GitHub does not answer: what it said the last time."""
    def fetch():
        path = os.path.join(_runtime("last"), re.sub(r"[^A-Za-z0-9-]", "_", key) + ".json")
        try:
            value = fn()
        except Exception as e:
            try:
                with open(path, encoding="utf-8") as f:
                    last = json.load(f)
                value = last["value"]
                _stale[key] = {"time": last["time"], "why": str(e)}
            except (OSError, ValueError, KeyError, TypeError):
                raise e from None
            decky.logger.warning("%s: showing the last known answer: %s", key, e)
            return value
        _stale.pop(key, None)
        try:
            with open(path + ".tmp", "w", encoding="utf-8") as f:
                json.dump({"time": time.time(), "value": value}, f)
            os.replace(path + ".tmp", path)
        except OSError as e:
            decky.logger.warning("Could not remember %s: %s", key, e)
        return value
    return _cached(key, fetch)


def _settings_path():
    os.makedirs(decky.DECKY_PLUGIN_SETTINGS_DIR, exist_ok=True)
    return os.path.join(decky.DECKY_PLUGIN_SETTINGS_DIR, "settings.json")


def _load_settings():
    try:
        with open(_settings_path(), encoding="utf-8") as f:
            return json.load(f)
    except (OSError, ValueError):
        return {}


def _save_settings(data):
    tmp = _settings_path() + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        os.chmod(tmp, 0o600)  # the file can hold the private repo token
        json.dump(data, f, indent=2)
    os.replace(tmp, _settings_path())


def _addon_state(settings, addon_id):
    return settings.setdefault("addons", {}).setdefault(addon_id, {})


def _runtime(*parts):
    path = os.path.join(decky.DECKY_PLUGIN_RUNTIME_DIR, *parts)
    os.makedirs(path, exist_ok=True)
    return path


# ---------------------------------------------------------------------------
# Catalog
# ---------------------------------------------------------------------------

def load_public_catalog():
    def fetch():
        try:
            return json.loads(_http_get(CATALOG_URL, accept="application/json"))
        except Exception as e:
            decky.logger.warning("Catalog download failed, using bundled copy: %s", e)
            with open(os.path.join(decky.DECKY_PLUGIN_DIR, "catalog.json"), encoding="utf-8") as f:
                return json.load(f)
    return _cached("catalog", fetch)["addons"]


def load_private_catalog():
    if not _load_settings().get("private_token"):
        return []

    def fetch():
        data = json.loads(_private_get(PRIVATE_API + "/contents/catalog.json",
                                       accept="application/vnd.github.raw+json"))
        return [dict(a, repo=PRIVATE_REPO, private=True) for a in data["addons"]]
    return _remembered("private-catalog", fetch)


def set_private_token(token):
    """Check the token against the private repo and save it; an empty one removes it."""
    token = (token or "").strip()
    if token:
        if not re.fullmatch(r"[A-Za-z0-9_]+", token):
            raise RuntimeError("To nie wygląda na klucz GitHuba")
        _private_get(PRIVATE_API, token=token)
    settings = _load_settings()
    if token:
        settings["private_token"] = token
    else:
        settings.pop("private_token", None)
    _save_settings(settings)
    _cache.clear()
    _limited.clear()
    return {"ok": True}


def load_token_file():
    """Read the token from the newest klucz*.txt sent to the Deck; delete the file once the token works."""
    files = []
    for d in ("Downloads", "Pobrane", "Desktop", "Pulpit", "Documents", "Dokumenty", ""):
        for path in glob.glob(os.path.join(decky.DECKY_USER_HOME, d, "[Kk][Ll][Uu][Cc][Zz]*")):
            if os.path.isfile(path) and os.path.getsize(path) < 10000:
                files.append(path)
    if not files:
        raise RuntimeError("Nie widzę pliku klucz.txt w folderze Downloads na Decku")
    path = max(files, key=os.path.getmtime)
    with open(path, "rb") as f:
        text = f.read().replace(b"\0", b"").decode("utf-8", "ignore")  # Notepad may save UTF-16
    m = re.search(r"github_pat_[A-Za-z0-9_]+|ghp_[A-Za-z0-9]+", text)
    if not m:
        raise RuntimeError("W pliku " + os.path.basename(path) + " nie ma klucza GitHuba")
    set_private_token(m.group(0))
    os.remove(path)
    return {"ok": True}


def _addon(addon_id):
    for load in (load_public_catalog, load_private_catalog):
        for a in load():
            if a["id"] == addon_id:
                return a
    raise RuntimeError("Nieznany addon: " + addon_id)


def _owns(addon, folder):
    for f in addon["folders"]:
        if folder == f or (addon.get("match") == "prefix" and folder.startswith(f)):
            return True
    return False


# ---------------------------------------------------------------------------
# Finding the World of Warcraft AddOns folder
# ---------------------------------------------------------------------------

def _compatdata_roots():
    home = decky.DECKY_USER_HOME
    roots = [
        os.path.join(home, ".local/share/Steam/steamapps/compatdata"),
        os.path.join(home, ".steam/steam/steamapps/compatdata"),
    ]
    roots += glob.glob("/run/media/*/steamapps/compatdata")
    roots += glob.glob("/run/media/*/*/steamapps/compatdata")
    seen, out = set(), []
    for r in roots:
        real = os.path.realpath(r)
        if os.path.isdir(real) and real not in seen:
            seen.add(real)
            out.append(real)
    return out


def find_addons_dirs():
    found = []
    for root in _compatdata_roots():
        for pf in ("Program Files (x86)", "Program Files"):
            pattern = os.path.join(root, "*", "pfx", "drive_c", pf, "World of Warcraft", "_*_")
            for flavor_dir in glob.glob(pattern):
                if os.path.isdir(os.path.join(flavor_dir, "Interface", "AddOns")) or \
                   os.path.isdir(os.path.join(flavor_dir, "WTF")):
                    found.append(os.path.join(flavor_dir, "Interface", "AddOns"))
    return sorted(set(found))


def _score(addons_dir):
    flavor = os.path.basename(os.path.dirname(os.path.dirname(addons_dir)))
    has_any = os.path.isdir(os.path.join(addons_dir, "ConsolePortEdited")) or \
        os.path.isdir(os.path.join(addons_dir, "ConsolePort"))
    return (has_any, flavor == "_forever_", flavor == "_retail_")


def get_addons_dir():
    settings = _load_settings()
    saved = settings.get("addons_dir")
    if saved and os.path.isdir(os.path.dirname(saved)):
        return saved
    candidates = find_addons_dirs()
    if not candidates:
        return None
    best = max(candidates, key=_score)
    settings["addons_dir"] = best
    _save_settings(settings)
    return best


def _flavor_of(addons_dir):
    return os.path.basename(os.path.dirname(os.path.dirname(addons_dir))) if addons_dir else None


def _installed_dirs(addon, addons_dir):
    if not addons_dir or not os.path.isdir(addons_dir):
        return []
    return sorted(d for d in os.listdir(addons_dir)
                  if os.path.isdir(os.path.join(addons_dir, d)) and _owns(addon, d))


# ---------------------------------------------------------------------------
# GitHub releases
# ---------------------------------------------------------------------------

RESTART_RE = re.compile(r"<!--\s*restart:\s*(yes|no)\s*-->")


def list_releases(addon):
    def fetch():
        if addon.get("private"):
            data = json.loads(_private_get(PRIVATE_API + "/releases?per_page=50"))
        else:
            data = json.loads(_public_api_get("https://api.github.com/repos/" + addon["repo"] + "/releases?per_page=50"))
        out = []
        for rel in data:
            if rel.get("draft"):
                continue
            asset = next((a for a in rel.get("assets", [])
                          if a.get("name", "").startswith(addon["asset_prefix"] + "-")
                          and a["name"].endswith(".zip") and "Decky" not in a["name"]), None)
            if not asset:
                continue
            body = rel.get("body") or ""
            m = RESTART_RE.search(body)
            out.append({
                "tag": rel.get("tag_name"),
                "published": (rel.get("published_at") or "")[:10],
                "url": asset.get("url" if addon.get("private") else "browser_download_url"),
                "restart": bool(m and m.group(1) == "yes"),
                "notes": RESTART_RE.sub("", body).strip(),
            })
        return out
    return _remembered("releases:" + addon["id"], fetch)


def _restart_between(releases, installed_tag, target_tag):
    """True if any release after installed_tag up to target_tag needs a restart."""
    tags = [r["tag"] for r in releases]
    if target_tag not in tags:
        return False
    if installed_tag not in tags:  # unknown or original version: play it safe
        return True
    t = tags.index(target_tag)
    i = tags.index(installed_tag)
    if i <= t:  # going back: the versions being undone decide
        return any(r["restart"] for r in releases[i:t])
    return any(r["restart"] for r in releases[t:i])


# ---------------------------------------------------------------------------
# Install, rollback
# ---------------------------------------------------------------------------

def _snapshot(base, dirs):
    files, tocs = set(), {}
    for d in dirs:
        for root, _, names in os.walk(os.path.join(base, d)):
            for n in names:
                full = os.path.join(root, n)
                rel = os.path.relpath(full, base).replace(os.sep, "/")
                files.add(rel)
                if n.lower().endswith(".toc"):
                    with open(full, "rb") as f:
                        tocs[rel] = hashlib.sha1(f.read()).hexdigest()
    return files, tocs


def _validate_zip(addon, zf):
    tops = set()
    for name in zf.namelist():
        norm = name.replace("\\", "/")
        if norm.startswith("/") or ".." in norm.split("/"):
            raise ValueError("Niebezpieczna ścieżka w zipie: " + name)
        top = norm.split("/", 1)[0]
        if not _owns(addon, top):
            raise ValueError("Nieoczekiwany folder w zipie: " + top)
        tops.add(top)
    if not tops:
        raise ValueError("Pusty zip")
    return sorted(tops)


def _move_dirs(names, src, dst):
    os.makedirs(dst, exist_ok=True)
    for d in names:
        shutil.move(os.path.join(src, d), os.path.join(dst, d))


def install(addon_id, tag=None):
    addon = _addon(addon_id)
    addons_dir = get_addons_dir()
    if not addons_dir:
        raise RuntimeError("Nie znalazłem folderu AddOns World of Warcraft")
    os.makedirs(addons_dir, exist_ok=True)

    releases = list_releases(addon)
    if not releases:
        raise RuntimeError("Brak wydań na GitHubie")
    rel = releases[0] if not tag else next((r for r in releases if r["tag"] == tag), None)
    if not rel:
        raise RuntimeError("Nie ma wersji " + str(tag))

    settings = _load_settings()
    state = _addon_state(settings, addon_id)
    work = tempfile.mkdtemp(dir=_runtime("tmp"))
    try:
        zip_path = os.path.join(work, "addon.zip")
        with open(zip_path, "wb") as f:
            get = _private_get if addon.get("private") else _http_get
            f.write(get(rel["url"], accept="application/octet-stream", timeout=300))
        staging = os.path.join(work, "staging")
        with zipfile.ZipFile(zip_path) as zf:
            new_dirs = _validate_zip(addon, zf)
            zf.extractall(staging)

        old_dirs = _installed_dirs(addon, addons_dir)
        old_files, old_tocs = _snapshot(addons_dir, old_dirs)
        new_files, new_tocs = _snapshot(staging, new_dirs)

        backup = os.path.join(_runtime("backup"), addon_id)
        if old_dirs:  # keep exactly one previous version
            shutil.rmtree(backup, ignore_errors=True)
            _move_dirs(old_dirs, addons_dir, backup)
        try:
            _move_dirs(new_dirs, staging, addons_dir)
        except Exception:
            for d in _installed_dirs(addon, addons_dir):
                shutil.rmtree(os.path.join(addons_dir, d), ignore_errors=True)
            if old_dirs:
                _move_dirs(old_dirs, backup, addons_dir)
            raise

        if old_dirs:
            state["backup_tag"] = state.get("installed_tag") or "poprzednia (nieznana)"
        restart = (not old_dirs) or bool(new_files - old_files) or old_tocs != new_tocs
        state["installed_tag"] = rel["tag"]
        _save_settings(settings)
        return {"ok": True, "tag": rel["tag"], "restart_required": restart}
    finally:
        shutil.rmtree(work, ignore_errors=True)


def rollback(addon_id):
    """Swap the installed version with the kept previous one."""
    addon = _addon(addon_id)
    addons_dir = get_addons_dir()
    backup = os.path.join(_runtime("backup"), addon_id)
    backup_dirs = sorted(os.listdir(backup)) if os.path.isdir(backup) else []
    if not addons_dir or not backup_dirs:
        raise RuntimeError("Brak zapisanej poprzedniej wersji")

    settings = _load_settings()
    state = _addon_state(settings, addon_id)
    current = _installed_dirs(addon, addons_dir)
    old_files, old_tocs = _snapshot(addons_dir, current)
    new_files, new_tocs = _snapshot(backup, backup_dirs)

    swap = tempfile.mkdtemp(dir=_runtime("tmp"))
    _move_dirs(current, addons_dir, swap)
    _move_dirs(backup_dirs, backup, addons_dir)
    shutil.rmtree(backup, ignore_errors=True)
    _move_dirs(current, swap, backup)
    shutil.rmtree(swap, ignore_errors=True)

    state["installed_tag"], state["backup_tag"] = state.get("backup_tag"), state.get("installed_tag")
    _save_settings(settings)
    restart = bool(new_files - old_files) or old_tocs != new_tocs
    return {"ok": True, "tag": state["installed_tag"], "restart_required": restart}


# ---------------------------------------------------------------------------
# Game settings: send everything to the private repo, restore from it
# ---------------------------------------------------------------------------

GAME_RE = re.compile(rb"(^|[\\/\0])wow[a-z0-9_-]*\.exe", re.I)
ACCOUNT_RE = re.compile(r"^\s*SET\s+account(Name|List)\b", re.I)  # the Battle.net login
SETTINGS_TAG = "ustawienia-"


def _game_running():
    for path in glob.glob("/proc/[0-9]*/cmdline"):
        try:
            with open(path, "rb") as f:
                if GAME_RE.search(f.read()):
                    return True
        except OSError:
            pass
    return False


def _need_game_off():
    if _game_running():
        raise RuntimeError("Najpierw całkiem wyłącz grę")


def _wtf_dir():
    addons_dir = get_addons_dir()
    wtf = os.path.join(os.path.dirname(os.path.dirname(addons_dir)), "WTF") if addons_dir else None
    if not wtf or not os.path.isdir(wtf):
        raise RuntimeError("Nie znalazłem folderu z ustawieniami gry (WTF)")
    return wtf


def _config_lines(path, account):
    """Lines of Config.wtf: only the login lines, or everything but them."""
    try:
        with open(path, encoding="utf-8", errors="surrogateescape") as f:
            return [x for x in f.read().splitlines() if bool(ACCOUNT_RE.match(x)) == account]
    except OSError:
        return []


def _addon_versions(addons_dir):
    out = {}
    for d in sorted(os.listdir(addons_dir)):
        full = os.path.join(addons_dir, d)
        if not os.path.isdir(full):
            continue
        version = ""
        for toc in sorted(glob.glob(os.path.join(glob.escape(full), "*.toc"))):
            with open(toc, encoding="utf-8", errors="replace") as f:
                m = re.search(r"^##\s*Version:\s*(.+?)\s*$", f.read(), re.M | re.I)
            if m:
                version = m.group(1)
                break
        out[d] = version
    return out


# What the panel shows while the settings are being sent.
_progress = {"active": False}


class _CountingFile:
    """File whose reads move the upload progress."""

    def __init__(self, f):
        self.f = f
        self.marks = [(time.monotonic(), 0)]

    def read(self, size=-1):
        data = self.f.read(size)
        now, sent = time.monotonic(), _progress["done"] + len(data)
        _progress["done"] = sent
        if now - self.marks[-1][0] >= 0.5:  # speed over the last few seconds
            self.marks = (self.marks + [(now, sent)])[-7:]
            _progress["speed"] = int((sent - self.marks[0][1]) / (now - self.marks[0][0]))
        return data


def _count_files(wtf, addons_dir):
    dirs = [wtf] + [os.path.join(addons_dir, d) for d in os.listdir(addons_dir) if d.startswith("EllesmereUI")]
    return sum(len(names) for d in dirs for _, _, names in os.walk(d))


def _zip_tree(zf, src, arc):
    for root, _, names in os.walk(src):
        for n in names:
            full = os.path.join(root, n)
            rel = os.path.relpath(full, src).replace(os.sep, "/")
            if _progress.get("phase") == "pack":
                _progress["done"] += 1
            if arc == "WTF" and rel.lower().startswith("config.wtf"):
                zf.writestr(arc + "/" + rel, "\n".join(_config_lines(full, False)).encode("utf-8", "surrogateescape"))
            else:
                zf.write(full, arc + "/" + rel)


def _make_settings_zip(path, with_addon_files):
    wtf, addons_dir = _wtf_dir(), get_addons_dir()
    with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED, strict_timestamps=False) as zf:
        _zip_tree(zf, wtf, "WTF")
        zf.writestr("addons.json", json.dumps(
            {"flavor": _flavor_of(addons_dir), "addons": _addon_versions(addons_dir)}, indent=2, ensure_ascii=False))
        if with_addon_files:
            for d in sorted(os.listdir(addons_dir)):
                if d.startswith("EllesmereUI") and os.path.isdir(os.path.join(addons_dir, d)):
                    _zip_tree(zf, os.path.join(addons_dir, d), "AddOns/" + d)


def send_settings():
    try:
        return _send_settings()
    finally:
        _progress.clear()
        _progress["active"] = False


def _send_settings():
    _need_game_off()
    if not _load_settings().get("private_token"):
        raise RuntimeError("Najpierw dodaj klucz prywatny")
    if not json.loads(_private_get(PRIVATE_API)).get("private"):
        raise RuntimeError("Repo " + PRIVATE_REPO + " jest publiczne. Ustaw je jako Private")
    tag = SETTINGS_TAG + time.strftime("%Y%m%d-%H%M%S")
    work = tempfile.mkdtemp(dir=_runtime("tmp"))
    try:
        path = os.path.join(work, tag + ".zip")
        files = _count_files(_wtf_dir(), get_addons_dir())
        _progress.update(active=True, phase="pack", done=0, total=files, files=files, speed=0)
        _make_settings_zip(path, True)
        size = os.path.getsize(path)
        _progress.update(phase="connect", done=0, total=size)
        rel = json.loads(_private_get(PRIVATE_API + "/releases", data=json.dumps(
            {"tag_name": tag, "name": tag, "prerelease": True}).encode()))
        _progress["phase"] = "send"
        with open(path, "rb") as f:
            _private_get(PRIVATE_UPLOADS + "/releases/%d/assets?name=%s" % (rel["id"], urllib.parse.quote(tag + ".zip")),
                         data=_CountingFile(f), ctype="application/zip", size=size, timeout=900)
        return {"ok": True, "tag": tag, "size_mb": round(size / 1048576, 1)}
    finally:
        shutil.rmtree(work, ignore_errors=True)


# PortalShop's own saved file (its log is in it) for looking into what the addon did.
# Every sending is one more file in the same private release. The game may be running.
ANALYSIS_TAG = "dane-portalshop"
ANALYSIS_FILE = "PortalShopV2.lua"


def _analysis_release():
    for rel in json.loads(_private_get(PRIVATE_API + "/releases?per_page=100")):
        if rel["tag_name"] == ANALYSIS_TAG:
            return rel["id"]
    return json.loads(_private_get(PRIVATE_API + "/releases", data=json.dumps(
        {"tag_name": ANALYSIS_TAG, "name": "Dane PortalShop do analizy", "prerelease": True}).encode()))["id"]


def send_analysis():
    if not _load_settings().get("private_token"):
        raise RuntimeError("Najpierw dodaj klucz prywatny")
    if not json.loads(_private_get(PRIVATE_API)).get("private"):
        raise RuntimeError("Repo " + PRIVATE_REPO + " jest publiczne. Ustaw je jako Private")
    wtf, addons_dir = _wtf_dir(), get_addons_dir()
    files = glob.glob(os.path.join(glob.escape(wtf), "Account", "*", "SavedVariables", ANALYSIS_FILE))
    if not files:
        raise RuntimeError("Nie ma jeszcze danych PortalShop. Zrób /reload w grze")
    saved = max(os.path.getmtime(p) for p in files)
    name = "portalshop-" + time.strftime("%Y%m%d-%H%M%S") + ".zip"
    work = tempfile.mkdtemp(dir=_runtime("tmp"))
    try:
        path = os.path.join(work, name)
        with zipfile.ZipFile(path, "w", zipfile.ZIP_DEFLATED, strict_timestamps=False) as zf:
            for n, p in enumerate(sorted(files), 1):
                zf.write(p, "%d/%s" % (n, ANALYSIS_FILE))
            zf.writestr("info.json", json.dumps({
                "sent": time.strftime("%Y-%m-%d %H:%M:%S"),
                "saved": time.strftime("%Y-%m-%d %H:%M:%S", time.localtime(saved)),
                "game_running": _game_running(), "installed": _load_settings().get("addons", {}),
                "addons": _addon_versions(addons_dir)}, indent=2, ensure_ascii=False))
        size = os.path.getsize(path)
        with open(path, "rb") as f:
            _private_get(PRIVATE_UPLOADS + "/releases/%d/assets?name=%s" % (_analysis_release(), name),
                         data=f, ctype="application/zip", size=size, timeout=300)
        return {"ok": True, "age_min": max(0, int((time.time() - saved) // 60))}
    finally:
        shutil.rmtree(work, ignore_errors=True)


def list_settings():
    out = []
    for rel in json.loads(_private_get(PRIVATE_API + "/releases?per_page=100")):
        asset = next((a for a in rel.get("assets", []) if a["name"] == rel["tag_name"] + ".zip"
                      and a.get("state", "uploaded") == "uploaded"), None)
        if asset and rel["tag_name"].startswith(SETTINGS_TAG):
            out.append({"tag": rel["tag_name"], "url": asset["url"], "size_mb": round(asset["size"] / 1048576, 1)})
    return sorted(out, key=lambda x: x["tag"], reverse=True)


def restore_settings(tag):
    """Put the saved WTF files back; addon files are left alone. The current state is kept on the Deck first."""
    _need_game_off()
    item = next((x for x in list_settings() if x["tag"] == tag), None)
    if not item:
        raise RuntimeError("Nie ma kopii " + str(tag))
    wtf = _wtf_dir()
    work = tempfile.mkdtemp(dir=_runtime("tmp"))
    try:
        path = os.path.join(work, "s.zip")
        with open(path, "wb") as f:
            f.write(_private_get(item["url"], accept="application/octet-stream", timeout=900))
        staging = os.path.join(work, "staging")
        with zipfile.ZipFile(path) as zf:
            names = [n for n in zf.namelist() if n.startswith("WTF/") and not n.endswith("/")]
            if not names or any(".." in n.replace("\\", "/").split("/") for n in names):
                raise ValueError("Zła paczka z ustawieniami")
            zf.extractall(staging, names)
        _need_game_off()
        _make_settings_zip(os.path.join(_runtime("settings-backup"), "przed-przywroceniem.zip"), False)
        login = _config_lines(os.path.join(wtf, "Config.wtf"), True)
        shutil.copytree(os.path.join(staging, "WTF"), wtf, dirs_exist_ok=True)
        if login:
            with open(os.path.join(wtf, "Config.wtf"), "a", encoding="utf-8", errors="surrogateescape") as f:
                f.write("\n" + "\n".join(login) + "\n")
        return {"ok": True, "tag": tag}
    finally:
        shutil.rmtree(work, ignore_errors=True)


# ---------------------------------------------------------------------------
# Status for the panel
# ---------------------------------------------------------------------------

def _version_tuple(text):
    m = re.search(r"(\d+)\.(\d+)\.(\d+)", text or "")
    return tuple(map(int, m.groups())) if m else (0, 0, 0)


def store_update():
    """Version of this plugin, and the newer one when there is one."""
    try:
        with open(os.path.join(decky.DECKY_PLUGIN_DIR, "package.json"), encoding="utf-8") as f:
            current = json.load(f)["version"]
    except (OSError, ValueError, KeyError):
        current = None
    newer = None
    try:
        latest = _remembered("store-latest", lambda: json.loads(_public_api_get(
            "https://api.github.com/repos/" + STORE_REPO + "/releases/latest"))["tag_name"])
        if current and _version_tuple(latest) > _version_tuple(current):
            newer = ".".join(map(str, _version_tuple(latest)))
    except Exception as e:
        decky.logger.warning("Store version check failed: %s", e)
    return current, newer


def overview(force=False):
    if force:
        _cache.clear()
    addons_dir = get_addons_dir()
    settings = _load_settings()
    result = {"addons_dir": addons_dir, "flavor": _flavor_of(addons_dir), "addons": [], "error": None,
              "has_token": bool(settings.get("private_token")), "private_error": None, "notice": None}
    result["store_version"], result["store_update"] = store_update()
    try:
        catalog = list(load_public_catalog())
    except Exception as e:
        result["error"] = "Nie mogę wczytać listy addonów: " + str(e)
        return result
    try:
        catalog += load_private_catalog()
    except Exception as e:
        result["private_error"] = "Prywatne addony: " + str(e)

    for addon in catalog:
        state = settings.get("addons", {}).get(addon["id"], {})
        installed = bool(_installed_dirs(addon, addons_dir))
        item = {
            "id": addon["id"],
            "name": addon["name"],
            "description": addon.get("description", ""),
            "installed": installed,
            "installed_tag": state.get("installed_tag") if installed else None,
            "backup_tag": state.get("backup_tag") if os.path.isdir(
                os.path.join(decky.DECKY_PLUGIN_RUNTIME_DIR, "backup", addon["id"])) else None,
            "latest_tag": None,
            "update_available": False,
            "update_needs_restart": False,
            "error": None,
            "checked": None,
        }
        try:
            releases = list_releases(addon)
            old = _stale.get("releases:" + addon["id"])
            if old:
                item["checked"] = time.strftime("%d.%m %H:%M", time.localtime(old["time"]))
                result["notice"] = old["why"]
            if releases:
                item["latest_tag"] = releases[0]["tag"]
                item["update_available"] = installed and item["installed_tag"] != releases[0]["tag"]
                if item["update_available"]:
                    item["update_needs_restart"] = item["installed_tag"] is None or \
                        _restart_between(releases, item["installed_tag"], releases[0]["tag"])
        except Exception as e:
            item["error"] = str(e) if isinstance(e, RateLimited) else "Brak połączenia z GitHubem: " + str(e)
        result["addons"].append(item)
    return result


def versions(addon_id):
    addon = _addon(addon_id)
    state = _load_settings().get("addons", {}).get(addon_id, {})
    releases = list_releases(addon)
    installed = state.get("installed_tag")
    return [{
        "tag": r["tag"],
        "published": r["published"],
        "restart": _restart_between(releases, installed, r["tag"]) if installed else True,
        "installed": r["tag"] == installed,
        "notes": r["notes"][:400],
    } for r in releases]


def _migrate_old_plugin():
    """Carry over the installed ConsolePort version from the old 'ConsolePort Edited' plugin."""
    settings = _load_settings()
    if settings.get("migrated"):
        return
    old = os.path.join(os.path.dirname(decky.DECKY_PLUGIN_SETTINGS_DIR), "ConsolePort Edited", "settings.json")
    try:
        with open(old, encoding="utf-8") as f:
            data = json.load(f)
        if data.get("addons_dir"):
            settings.setdefault("addons_dir", data["addons_dir"])
        if data.get("installed_tag"):
            _addon_state(settings, "consoleport-edited").setdefault("installed_tag", data["installed_tag"])
    except (OSError, ValueError):
        pass
    settings["migrated"] = True
    _save_settings(settings)


# ---------------------------------------------------------------------------
# Decky entry point
# ---------------------------------------------------------------------------

class Plugin:
    async def _main(self):
        self.lock = asyncio.Lock()
        try:
            _migrate_old_plugin()
        except Exception:
            decky.logger.exception("Migration failed")
        decky.logger.info("BukLasu Addons loaded")

    async def _unload(self):
        pass

    async def _run(self, fn, *args):
        loop = asyncio.get_event_loop()
        try:
            return await loop.run_in_executor(None, fn, *args)
        except Exception as e:
            decky.logger.exception("Call failed")
            return {"ok": False, "error": str(e)}

    async def get_overview(self, force=False):
        return await self._run(overview, bool(force))

    async def get_versions(self, addon_id):
        result = await self._run(versions, addon_id)
        return result if isinstance(result, list) else []

    async def install(self, addon_id, tag=None):
        async with self.lock:
            return await self._run(install, addon_id, tag or None)

    async def rollback(self, addon_id):
        async with self.lock:
            return await self._run(rollback, addon_id)

    async def set_token(self, token=""):
        async with self.lock:
            return await self._run(set_private_token, token)

    async def load_token_file(self):
        async with self.lock:
            return await self._run(load_token_file)

    async def send_settings(self):
        async with self.lock:
            return await self._run(send_settings)

    async def send_analysis(self):
        async with self.lock:
            return await self._run(send_analysis)

    async def get_progress(self):
        return dict(_progress)

    async def list_settings(self):
        result = await self._run(list_settings)
        return result if isinstance(result, list) else []

    async def restore_settings(self, tag):
        async with self.lock:
            return await self._run(restore_settings, tag)
