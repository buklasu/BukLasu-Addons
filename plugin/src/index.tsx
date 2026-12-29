import {
  ButtonItem,
  DialogButton,
  Field,
  Focusable,
  ModalRoot,
  PanelSection,
  PanelSectionRow,
  ProgressBarWithInfo,
  TextField,
  showModal,
  staticClasses,
} from "@decky/ui";
import { callable, definePlugin, toaster } from "@decky/api";
import { useEffect, useState } from "react";
import { FaStore } from "react-icons/fa";

type Addon = {
  id: string;
  name: string;
  description: string;
  installed: boolean;
  installed_tag: string | null;
  backup_tag: string | null;
  latest_tag: string | null;
  update_available: boolean;
  update_needs_restart: boolean;
  checked: string | null;
  error: string | null;
};

type Overview = {
  addons_dir: string | null;
  flavor: string | null;
  addons: Addon[];
  error: string | null;
  has_token: boolean;
  private_error: string | null;
  notice: string | null;
  store_version: string | null;
  store_update: string | null;
};

type Version = {
  tag: string;
  published: string;
  restart: boolean;
  installed: boolean;
  notes: string;
};

type Result = { ok: boolean; tag?: string; restart_required?: boolean; error?: string };

const getOverview = callable<[force: boolean], Overview>("get_overview");
const getVersions = callable<[addonId: string], Version[]>("get_versions");
const installAddon = callable<[addonId: string, tag: string | null], Result>("install");
const rollbackAddon = callable<[addonId: string], Result>("rollback");
const setToken = callable<[token: string], Result>("set_token");
const loadTokenFile = callable<[], Result>("load_token_file");
type Saved = { tag: string; size_mb: number };
const sendSettings = callable<[], Result & { size_mb?: number }>("send_settings");
const sendAnalysis = callable<[], Result & { age_min?: number }>("send_analysis");
type Progress = {
  active: boolean;
  phase?: "pack" | "connect" | "send";
  done?: number;
  total?: number;
  files?: number;
  speed?: number;
};
const getProgress = callable<[], Progress>("get_progress");
const listSettings = callable<[], Saved[]>("list_settings");
const restoreSettings = callable<[tag: string], Result>("restore_settings");

const TITLE = "BukLasu Addons";
const STORE_ZIP = "https://github.com/buklasu/BukLasu-Addons/releases/latest/download/BukLasu-Addons.zip";

// Same request as Decky's "Install plugin from URL"; Decky then asks to confirm.
async function updateStore() {
  try {
    await (window as any).DeckyBackend.call("utilities/install_plugin", STORE_ZIP, "BukLasu-Addons");
  } catch (e) {
    toaster.toast({ title: TITLE, body: `Nie udało się uruchomić aktualizacji sklepu: ${e}` });
  }
}

function afterText(res: Result) {
  return res.restart_required ? "⚠ Wyłącz i włącz grę ponownie." : "Wystarczy /reload w grze.";
}

function report(name: string, res: Result) {
  if (res.ok) {
    toaster.toast({ title: TITLE, body: `${name}: ${res.tag}. ${afterText(res)}` });
  } else {
    toaster.toast({ title: TITLE, body: `${name}: błąd: ${res.error ?? "nieznany"}` });
  }
}

function VersionsModal(props: {
  addon: Addon;
  closeModal?: () => void;
  onDone: () => void;
}) {
  const [list, setList] = useState<Version[] | null>(null);
  const [busy, setBusy] = useState(false);

  useEffect(() => {
    getVersions(props.addon.id).then(setList);
  }, []);

  const pick = async (v: Version) => {
    setBusy(true);
    const res = await installAddon(props.addon.id, v.tag);
    report(props.addon.name, res);
    setBusy(false);
    props.closeModal?.();
    props.onDone();
  };

  return (
    <ModalRoot closeModal={props.closeModal}>
      <div style={{ fontSize: "1.2em", fontWeight: "bold", marginBottom: "8px" }}>
        {props.addon.name}: wszystkie wersje
      </div>
      {!list && <div>Wczytuję…</div>}
      {list && list.length === 0 && <div>Brak wersji na GitHubie.</div>}
      <Focusable style={{ display: "flex", flexDirection: "column", gap: "6px" }}>
        {list?.map((v) => (
          <DialogButton key={v.tag} disabled={busy || v.installed} onClick={() => pick(v)}>
            {v.tag}  ·  {v.published}
            {v.installed ? "  ·  zainstalowana" : v.restart ? "  ·  ⚠ restart gry" : "  ·  /reload"}
          </DialogButton>
        ))}
      </Focusable>
    </ModalRoot>
  );
}

function TokenModal(props: { hasToken: boolean; closeModal?: () => void; onDone: () => void }) {
  const [value, setValue] = useState("");
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<string | null>(null);

  const save = (token: string) => finish(setToken(token), token ? "Klucz działa i jest zapisany." : "Klucz usunięty.");
  const fromFile = () => finish(loadTokenFile(), "Klucz działa i jest zapisany. Plik usunięty.");

  const finish = async (call: Promise<Result>, done: string) => {
    setBusy(true);
    setError(null);
    const res = await call;
    setBusy(false);
    if (!res.ok) {
      setError(res.error ?? "nieznany błąd");
      return;
    }
    toaster.toast({ title: TITLE, body: done });
    props.closeModal?.();
    props.onDone();
  };

  return (
    <ModalRoot closeModal={props.closeModal}>
      <div style={{ fontSize: "1.2em", fontWeight: "bold", marginBottom: "8px" }}>Klucz do prywatnych addonów</div>
      <TextField
        label="Wklej klucz z GitHuba"
        description={error ? `Błąd: ${error}` : "Zostaje tylko na tym Decku."}
        bIsPassword={true}
        value={value}
        onChange={(e) => setValue(e.target.value)}
      />
      <Focusable style={{ display: "flex", gap: "6px", marginTop: "10px" }}>
        <DialogButton disabled={busy} onClick={fromFile}>
          Wczytaj z pliku klucz.txt
        </DialogButton>
        <DialogButton disabled={busy || !value.trim()} onClick={() => save(value)}>
          {busy ? "Sprawdzam…" : "Zapisz"}
        </DialogButton>
        {props.hasToken && (
          <DialogButton disabled={busy} onClick={() => save("")}>
            Usuń klucz
          </DialogButton>
        )}
      </Focusable>
    </ModalRoot>
  );
}

function SendProgress(props: { sending: boolean; onActive: (active: boolean) => void }) {
  const [p, setP] = useState<Progress>({ active: false });

  // Also picks up a transfer that was started before the panel was closed.
  useEffect(() => {
    let live = true;
    let timer: any;
    const tick = async () => {
      const now = await getProgress();
      if (!live) return;
      setP(now);
      props.onActive(now.active);
      if (now.active || props.sending) timer = setTimeout(tick, 500);
    };
    tick();
    return () => {
      live = false;
      clearTimeout(timer);
    };
  }, [props.sending]);

  if (!p.active) return null;
  const mb = (n = 0) => (n / 1048576).toFixed(1);
  const done = p.done ?? 0;
  const total = p.total ?? 0;
  const pct = total ? Math.min(100, Math.floor((done * 100) / total)) : 0;
  const left = p.speed ? Math.ceil((total - done) / p.speed) : 0;
  let title = "Łączę z GitHubem…";
  let info = `${p.files ?? 0} plików, ${mb(total)} MB`;
  if (p.phase === "pack") {
    title = `Pakuję: ${pct}%`;
    info = `Plik ${done} z ${total}`;
  } else if (p.phase === "send") {
    title = done >= total ? "Kończę…" : `Wysyłam: ${pct}%`;
    info = `${mb(done)} z ${mb(total)} MB (${p.files} plików)`;
    if (p.speed && done < total) info += `, ${mb(p.speed)} MB/s, zostało ok. ${left} s`;
  }
  return (
    <PanelSectionRow>
      <ProgressBarWithInfo
        nProgress={p.phase === "connect" ? 0 : pct}
        indeterminate={p.phase === "connect"}
        sOperationText={title}
        description={info}
        layout="below"
        bottomSeparator="none"
      />
    </PanelSectionRow>
  );
}

function RestoreModal(props: { closeModal?: () => void }) {
  const [list, setList] = useState<Saved[] | null>(null);
  const [busy, setBusy] = useState(false);
  const [picked, setPicked] = useState<string | null>(null);

  useEffect(() => {
    listSettings().then(setList);
  }, []);

  const pick = async (tag: string) => {
    if (picked !== tag) {
      setPicked(tag);
      return;
    }
    setBusy(true);
    const res = await restoreSettings(tag);
    setBusy(false);
    toaster.toast({ title: TITLE, body: res.ok ? "Ustawienia przywrócone." : `Błąd: ${res.error ?? "nieznany"}` });
    if (res.ok) props.closeModal?.();
  };

  return (
    <ModalRoot closeModal={props.closeModal}>
      <div style={{ fontSize: "1.2em", fontWeight: "bold", marginBottom: "8px" }}>Przywróć ustawienia gry</div>
      <div style={{ marginBottom: "8px" }}>Gra musi być wyłączona. Obecne ustawienia zostaną zastąpione.</div>
      {!list && <div>Wczytuję…</div>}
      {list && list.length === 0 && <div>Nie ma jeszcze żadnej kopii.</div>}
      <Focusable style={{ display: "flex", flexDirection: "column", gap: "6px" }}>
        {list?.map((v) => (
          <DialogButton key={v.tag} disabled={busy} onClick={() => pick(v.tag)}>
            {picked === v.tag ? "Na pewno? Naciśnij jeszcze raz: " : ""}
            {v.tag.replace("ustawienia-", "")}  ·  {v.size_mb} MB
          </DialogButton>
        ))}
      </Focusable>
    </ModalRoot>
  );
}

// Short names for the narrow panel.
function shortName(a: Addon) {
  return a.name.replace("(edited by BukLasu)", "").replace("Console Port", "ConsolePort").replace("PortalShop BukLasu", "PortalShop").trim();
}

function status(a: Addon) {
  if (a.error) return a.error;
  if (!a.installed) return "Niezainstalowany";
  const when = a.checked ? ` (stan z ${a.checked})` : "";
  if (a.update_available) return "⬆ Jest nowa wersja" + when;
  return "✓ Aktualny" + when;
}

function afterUpdate(a: Addon) {
  return `${a.latest_tag}. Potem ${a.update_needs_restart ? "wyłącz i włącz grę" : "/reload w grze"}.`;
}

type PageProps = { addon: Addon; busy: boolean; setBusy: (b: boolean) => void; refresh: () => Promise<void> };

async function runInstall(p: PageProps) {
  p.setBusy(true);
  report(p.addon.name, await installAddon(p.addon.id, null));
  await p.refresh();
  p.setBusy(false);
}

// Everything about one addon, on its own page.
function AddonPage(props: PageProps & { canSend: boolean; onBack: () => void }) {
  const a = props.addon;

  const doRollback = async () => {
    props.setBusy(true);
    report(a.name, await rollbackAddon(a.id));
    await props.refresh();
    props.setBusy(false);
  };

  const doAnalysis = async () => {
    props.setBusy(true);
    const res = await sendAnalysis();
    props.setBusy(false);
    const age = res.age_min ?? 0;
    toaster.toast({
      title: TITLE,
      body: !res.ok
        ? `Błąd: ${res.error ?? "nieznany"}`
        : age < 3
          ? "Dane wysłane."
          : `Wysłane, ale dane są sprzed ${age} min. Zrób /reload i wyślij jeszcze raz.`,
    });
  };

  return (
    <>
      <PanelSection>
        <PanelSectionRow>
          <ButtonItem layout="below" onClick={props.onBack}>
            ← Wróć do listy
          </ButtonItem>
        </PanelSectionRow>
      </PanelSection>
      <PanelSection title={shortName(a)}>
        <PanelSectionRow>
          <Field label={status(a)} description={a.installed ? a.installed_tag ?? "nieznana wersja" : a.description} />
        </PanelSectionRow>
        {(a.update_available || !a.installed) && (
          <PanelSectionRow>
            <ButtonItem
              layout="below"
              disabled={props.busy || !a.latest_tag}
              onClick={() => runInstall(props)}
              description={a.latest_tag ? (a.installed ? afterUpdate(a) : a.latest_tag) : undefined}
            >
              {a.installed ? "Zaktualizuj" : "Zainstaluj"}
            </ButtonItem>
          </PanelSectionRow>
        )}
      </PanelSection>
      {props.canSend && a.id === "portalshop-buklasu" && (
        <PanelSection title="Coś nie działa?">
          <PanelSectionRow>
            <ButtonItem
              layout="below"
              disabled={props.busy}
              onClick={doAnalysis}
              description="Najpierw zrób /reload w grze."
            >
              Wyślij dane do analizy
            </ButtonItem>
          </PanelSectionRow>
        </PanelSection>
      )}
      <PanelSection title="Wersje">
        {a.backup_tag && (
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={props.busy} onClick={doRollback} description={a.backup_tag}>
              Cofnij do poprzedniej
            </ButtonItem>
          </PanelSectionRow>
        )}
        <PanelSectionRow>
          <ButtonItem
            layout="below"
            disabled={props.busy}
            onClick={() => showModal(<VersionsModal addon={a} onDone={props.refresh} />)}
          >
            Wszystkie wersje
          </ButtonItem>
        </PanelSectionRow>
        {a.installed && !a.update_available && (
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={props.busy || !a.latest_tag} onClick={() => runInstall(props)}>
              Zainstaluj ponownie
            </ButtonItem>
          </PanelSectionRow>
        )}
      </PanelSection>
    </>
  );
}

function Content() {
  const [data, setData] = useState<Overview | null>(null);
  const [busy, setBusy] = useState(false);
  const [sending, setSending] = useState(false);
  const [active, setActive] = useState(false);
  const [open, setOpen] = useState<string | null>(null);

  const refresh = async (force = false) => {
    setData(await getOverview(force));
  };

  useEffect(() => {
    refresh(false);
  }, []);

  const doSend = async () => {
    setBusy(true);
    setSending(true);
    const res = await sendSettings();
    setSending(false);
    setBusy(false);
    toaster.toast({
      title: TITLE,
      body: res.ok ? `Ustawienia wysłane (${res.size_mb} MB).` : `Błąd: ${res.error ?? "nieznany"}`,
    });
  };

  const reload = () => refresh(true);
  const locked = busy || active;
  const addons = data?.addons_dir ? data.addons : [];
  const shown = addons.find((a) => a.id === open);
  const updates = addons.filter((a) => a.update_available);

  if (data && shown) {
    return (
      <AddonPage
        key={shown.id}
        addon={shown}
        busy={locked}
        setBusy={setBusy}
        refresh={reload}
        canSend={data.has_token}
        onBack={() => setOpen(null)}
      />
    );
  }

  const problem = !data
    ? "Sprawdzam…"
    : data.error ?? (data.addons_dir ? null : "Nie znalazłem folderu AddOns World of Warcraft.");

  return (
    <>
      {problem && (
        <PanelSection>
          <PanelSectionRow>
            <Field description={problem} />
          </PanelSectionRow>
        </PanelSection>
      )}
      {data?.notice && !problem && (
        <PanelSection>
          <PanelSectionRow>
            <Field description={`${data.notice}. Pokazuję ostatnią znaną listę.`} />
          </PanelSectionRow>
        </PanelSection>
      )}
      {(data?.store_update || updates.length > 0) && (
        <PanelSection title="Do aktualizacji">
          {data?.store_update && (
            <PanelSectionRow>
              <ButtonItem layout="below" disabled={locked} onClick={updateStore} description={data.store_update}>
                ⬆ Sklep
              </ButtonItem>
            </PanelSectionRow>
          )}
          {updates.map((a) => (
            <PanelSectionRow key={a.id}>
              <ButtonItem
                layout="below"
                disabled={locked}
                onClick={() => runInstall({ addon: a, busy: locked, setBusy, refresh: reload })}
                description={afterUpdate(a)}
              >
                ⬆ {shortName(a)}
              </ButtonItem>
            </PanelSectionRow>
          ))}
        </PanelSection>
      )}
      {addons.length > 0 && (
        <PanelSection title="Moje addony">
          {addons.map((a) => (
            <PanelSectionRow key={a.id}>
              <ButtonItem layout="below" onClick={() => setOpen(a.id)} description={status(a)}>
                {shortName(a)}
              </ButtonItem>
            </PanelSectionRow>
          ))}
          {data?.private_error && (
            <PanelSectionRow>
              <Field description={data.private_error} />
            </PanelSectionRow>
          )}
        </PanelSection>
      )}
      {data?.has_token && (
        <PanelSection title="Kopia ustawień gry">
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={locked} onClick={doSend} description="Gra musi być wyłączona.">
              Wyślij wszystkie ustawienia
            </ButtonItem>
          </PanelSectionRow>
          <SendProgress sending={sending} onActive={setActive} />
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={locked} onClick={() => showModal(<RestoreModal />)}>
              Przywróć ustawienia
            </ButtonItem>
          </PanelSectionRow>
        </PanelSection>
      )}
      {data && (
        <PanelSection title="Sklep">
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={locked} onClick={reload}>
              Sprawdź aktualizacje
            </ButtonItem>
          </PanelSectionRow>
          <PanelSectionRow>
            <ButtonItem
              layout="below"
              disabled={locked}
              onClick={() => showModal(<TokenModal hasToken={data.has_token} onDone={reload} />)}
            >
              {data.has_token ? "Zmień klucz prywatny" : "Dodaj klucz prywatny"}
            </ButtonItem>
          </PanelSectionRow>
          <PanelSectionRow>
            <Field
              description={[data.store_version && `Sklep ${data.store_version}`, data.flavor && `gra ${data.flavor}`]
                .filter(Boolean)
                .join("  ·  ")}
            />
          </PanelSectionRow>
        </PanelSection>
      )}
    </>
  );
}

export default definePlugin(() => {
  // Tell about waiting updates once, when the Deck starts.
  setTimeout(async () => {
    try {
      const o = await getOverview(true);
      const waiting = o.addons.filter((a) => a.update_available).map((a) => a.name);
      if (o.store_update) waiting.unshift("sklep");
      if (waiting.length) {
        toaster.toast({
          title: TITLE,
          body: "Aktualizacje: " + waiting.join(", "),
        });
      }
    } catch (e) {
      // offline at boot: nothing to say
    }
  }, 15000);

  return {
    name: TITLE,
    titleView: <div className={staticClasses.Title}>{TITLE}</div>,
    content: <Content />,
    icon: <FaStore />,
    onDismount() {},
  };
});
