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
  error: string | null;
};

type Overview = {
  addons_dir: string | null;
  flavor: string | null;
  addons: Addon[];
  error: string | null;
  has_token: boolean;
  private_error: string | null;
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

function AddonSection(props: {
  addon: Addon;
  busy: boolean;
  setBusy: (b: boolean) => void;
  refresh: () => void;
  canSend: boolean;
}) {
  const a = props.addon;

  const doInstall = async () => {
    props.setBusy(true);
    report(a.name, await installAddon(a.id, null));
    props.setBusy(false);
    props.refresh();
  };

  const doRollback = async () => {
    props.setBusy(true);
    report(a.name, await rollbackAddon(a.id));
    props.setBusy(false);
    props.refresh();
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

  let mainLabel = "Zainstaluj";
  if (a.installed) mainLabel = a.update_available ? "Zaktualizuj" : "Zainstaluj ponownie";

  const latest = a.latest_tag
    ? a.latest_tag +
      (a.update_available
        ? a.update_needs_restart
          ? "  •  aktualizacja (⚠ restart gry)"
          : "  •  aktualizacja (/reload)"
        : a.installed
          ? "  •  masz najnowszą"
          : "")
    : a.error ?? "…";

  return (
    <PanelSection title={a.name}>
      <PanelSectionRow>
        <Field
          label="Zainstalowana"
          description={a.installed ? a.installed_tag ?? "tak (nieznana wersja)" : "nie"}
        />
      </PanelSectionRow>
      <PanelSectionRow>
        <Field label="Najnowsza" description={latest} />
      </PanelSectionRow>
      <PanelSectionRow>
        <ButtonItem layout="below" disabled={props.busy || !a.latest_tag} onClick={doInstall}>
          {mainLabel}
        </ButtonItem>
      </PanelSectionRow>
      {props.canSend && a.id === "portalshop-buklasu" && (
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
      )}
      {a.backup_tag && (
        <PanelSectionRow>
          <ButtonItem layout="below" disabled={props.busy} onClick={doRollback}>
            Cofnij do poprzedniej ({a.backup_tag})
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
    </PanelSection>
  );
}

function Content() {
  const [data, setData] = useState<Overview | null>(null);
  const [busy, setBusy] = useState(false);
  const [sending, setSending] = useState(false);
  const [active, setActive] = useState(false);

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

  return (
    <>
      {data?.store_update && (
        <PanelSection title="Aktualizacja sklepu">
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={busy} onClick={updateStore}>
              Zaktualizuj sklep do {data.store_update}
            </ButtonItem>
          </PanelSectionRow>
        </PanelSection>
      )}
      {data?.error && (
        <PanelSection>
          <PanelSectionRow>
            <Field description={data.error} />
          </PanelSectionRow>
        </PanelSection>
      )}
      {data && !data.addons_dir && (
        <PanelSection>
          <PanelSectionRow>
            <Field description="Nie znalazłem folderu AddOns World of Warcraft." />
          </PanelSectionRow>
        </PanelSection>
      )}
      {!data && (
        <PanelSection>
          <PanelSectionRow>
            <Field description="Sprawdzam…" />
          </PanelSectionRow>
        </PanelSection>
      )}
      {data?.addons_dir &&
        data.addons.map((a) => (
          <AddonSection
            key={a.id}
            addon={a}
            busy={busy || active}
            setBusy={setBusy}
            refresh={() => refresh(true)}
            canSend={data.has_token}
          />
        ))}
      <PanelSection>
        <PanelSectionRow>
          <ButtonItem layout="below" disabled={busy} onClick={() => refresh(true)}>
            Sprawdź aktualizacje
          </ButtonItem>
        </PanelSectionRow>
        {data?.private_error && (
          <PanelSectionRow>
            <Field description={data.private_error} />
          </PanelSectionRow>
        )}
        {data && (
          <PanelSectionRow>
            <ButtonItem
              layout="below"
              disabled={busy}
              onClick={() => showModal(<TokenModal hasToken={data.has_token} onDone={() => refresh(true)} />)}
            >
              {data.has_token ? "Zmień klucz prywatny" : "Dodaj klucz prywatny"}
            </ButtonItem>
          </PanelSectionRow>
        )}
        {data?.has_token && (
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={busy || active} onClick={doSend}>
              Wyślij wszystkie ustawienia
            </ButtonItem>
          </PanelSectionRow>
        )}
        {data?.has_token && <SendProgress sending={sending} onActive={setActive} />}
        {data?.has_token && (
          <PanelSectionRow>
            <ButtonItem layout="below" disabled={busy} onClick={() => showModal(<RestoreModal />)}>
              Przywróć ustawienia
            </ButtonItem>
          </PanelSectionRow>
        )}
        {data?.flavor && (
          <PanelSectionRow>
            <Field description={`Gra: ${data.flavor}`} />
          </PanelSectionRow>
        )}
        {data?.store_version && (
          <PanelSectionRow>
            <Field description={`Wersja sklepu: ${data.store_version}`} />
          </PanelSectionRow>
        )}
      </PanelSection>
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
