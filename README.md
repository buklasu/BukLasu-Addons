# BukLasu Addons

Personal World of Warcraft addon store for the Steam Deck, as a Decky plugin.

## Install on the Steam Deck

Decky → Settings → General → Developer mode on → Developer → Install plugin from URL:

```
https://github.com/buklasu/BukLasu-Addons/releases/latest/download/BukLasu-Addons.zip
```

## Windows

The same store as a normal Windows program: `BukLasu-Addons-PC.exe` from the newest `pc-v*` release on the
[releases page](https://github.com/buklasu/BukLasu-Addons/releases). It updates itself. Source: [`pc/`](pc).
To publish a new version, change `pc/VERSION` and the numbers in `pc/app.rc`.

## Addons in the store

Listed in [`catalog.json`](catalog.json). Each addon lives in its own repo and publishes a release
on every push to its main branch (`v<version>-buklasu<N>`), with release notes and a restart flag.

| Addon | Repo | Where |
|---|---|---|
| Console Port (edited by BukLasu) | [buklasu/ConsolePort](https://github.com/buklasu/ConsolePort) | Steam Deck |
| Taxi Portal | [buklasu/PortalShopV2](https://github.com/buklasu/PortalShopV2) | PC and Steam Deck |
| BukLasu Windows | [buklasu/BukLasuWindows](https://github.com/buklasu/BukLasuWindows) | PC and Steam Deck |
| BukLasu Setup | [`setup/`](setup) in this repo, releases `setup-v*` | PC and Steam Deck |
| BukLasu Shopping | [`shopping/`](shopping) in this repo, releases `shopping-v*` | PC and Steam Deck |

## What the plugin does

- Shows the installed and the latest version of every addon, and whether an update needs `/reload` or a game restart.
- Install / update, roll back to the previous version, or pick any version from the list.
- Keeps one previous version as a backup; never touches folders that belong to other addons.
- Optional: with a token for a private repo, installs private addons, and sends or restores the game settings,
  and sends PortalShop's saved data (its log) for analysis.
- Shows a notification at startup when updates are waiting.

To add an addon: give it the same release workflow (`.github/workflows/auto-release.yml` and
`.github/scripts/release_notes.sh` from one of the addon repos) and add an entry to `catalog.json`.
