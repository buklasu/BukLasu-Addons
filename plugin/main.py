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
USER_AGENT = "BukLasu-Addons-Decky"
CACHE_SECONDS = 90
_cache = {}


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


def _cached(key, fn):
    hit = _cache.get(key)
    if hit and time.time() - hit[0] < CACHE_SECONDS:
        return hit[1]
    value = fn()
    _cache[key] = (time.time(), value)
    return value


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

def load_catalog():
    def fetch():
        try:
            return json.loads(_http_get(CATALOG_URL, accept="application/json"))
        except Exception as e:
            decky.logger.warning("Catalog download failed, using bundled copy: %s", e)
            with open(os.path.join(decky.DECKY_PLUGIN_DIR, "catalog.json"), encoding="utf-8") as f:
                return json.load(f)
    return _cached("catalog", fetch)["addons"]


def _addon(addon_id):
    for a in load_catalog():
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
        data = json.loads(_http_get("https://api.github.com/repos/" + addon["repo"] + "/releases?per_page=50"))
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
                "url": asset.get("browser_download_url"),
                "restart": bool(m and m.group(1) == "yes"),
                "notes": RESTART_RE.sub("", body).strip(),
            })
        return out
    return _cached("releases:" + addon["id"], fetch)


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
            f.write(_http_get(rel["url"], accept="application/octet-stream", timeout=300))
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
# Status for the panel
# ---------------------------------------------------------------------------

def overview(force=False):
    if force:
        _cache.clear()
    addons_dir = get_addons_dir()
    settings = _load_settings()
    result = {"addons_dir": addons_dir, "flavor": _flavor_of(addons_dir), "addons": [], "error": None}
    try:
        catalog = load_catalog()
    except Exception as e:
        result["error"] = "Nie mogę wczytać listy addonów: " + str(e)
        return result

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
        }
        try:
            releases = list_releases(addon)
            if releases:
                item["latest_tag"] = releases[0]["tag"]
                item["update_available"] = installed and item["installed_tag"] != releases[0]["tag"]
                if item["update_available"]:
                    item["update_needs_restart"] = item["installed_tag"] is None or \
                        _restart_between(releases, item["installed_tag"], releases[0]["tag"])
        except Exception as e:
            item["error"] = "Brak połączenia z GitHubem: " + str(e)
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
