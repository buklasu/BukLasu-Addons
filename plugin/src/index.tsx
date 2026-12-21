import {
  ButtonItem,
  DialogButton,
  Field,
  Focusable,
  ModalRoot,
  PanelSection,
  PanelSectionRow,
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

const TITLE = "BukLasu Addons";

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

function AddonSection(props: { addon: Addon; busy: boolean; setBusy: (b: boolean) => void; refresh: () => void }) {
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

  const refresh = async (force = false) => {
    setData(await getOverview(force));
  };

  useEffect(() => {
    refresh(false);
  }, []);

  return (
    <>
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
          <AddonSection key={a.id} addon={a} busy={busy} setBusy={setBusy} refresh={() => refresh(true)} />
        ))}
      <PanelSection>
        <PanelSectionRow>
          <ButtonItem layout="below" disabled={busy} onClick={() => refresh(true)}>
            Sprawdź aktualizacje
          </ButtonItem>
        </PanelSectionRow>
        {data?.flavor && (
          <PanelSectionRow>
            <Field description={`Gra: ${data.flavor}`} />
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
      const waiting = o.addons.filter((a) => a.update_available);
      if (waiting.length) {
        toaster.toast({
          title: TITLE,
          body: "Aktualizacje: " + waiting.map((a) => a.name).join(", "),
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
