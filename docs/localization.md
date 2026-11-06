# Localization

Languages, in release order: **English** (`en`, source), **Português (Brasil)** (`pt_BR`),
**Deutsch** (`de`), **Русский** (`ru`), **Français** (`fr`), **Polski** (`pl`),
**Türkçe** (`tr`), **Español** (`es`), **Italiano** (`it`).

The same list, in the same order, as Scrapfall and the QtMesh Games launcher.

## How it works

* Tables: `app/i18n/<code>.js` — plain `var strings = { "key": "text" }` modules.
  One complete sentence per key; placeholders `{name}`; no sentence assembly from fragments.
* Access: the `Loc` QML singleton (`app/Loc.qml`): `Loc.tr("menu.campaign")`,
  `Loc.tr("hud.iron", { n: 150 })`. Bindings re-evaluate when `Loc.language` changes, so
  switching the language in Settings updates every screen live.
* Mission texts (objectives, messages, dialogue, outcome, briefing) are keys as well;
  `Loc.trOr(keyOrText)` resolves a key and passes a literal through, so older or test
  definitions with literal text still work.
* Unit/building names: `unit.<typeId>`, `building.<typeId>` (the `name` fields in
  `balance.js` are the untranslated fallback).
* Which language is used (first match wins):
  1. The player's choice in Settings, unless it is Auto (`settings.language` is `""`).
  2. The QtMesh Games launcher. Native launches receive `QTMESH_LANG` (`pt_BR`, `pt-BR`
     and `pt` all match). Web launches receive the same code as the `qtmesh_lang` query
     parameter; `web/index.template.html` copies it into `QTMESH_LANG` and `--lang=`.
     The launcher only sends a language the game's manifest lists.
  3. The device / OS language (`pt*` → `pt_BR`, `de*` → `de`, and so on).
  4. English.
* `--lang=<code>` on the command line is accepted for screenshots and tests.
* Language names in the settings list are each language's own name and are never translated.
  Auto is labeled `Auto · <name>`, same as Scrapfall.

## Key naming

`<area>.<item>[.<detail>]`: `menu.*`, `campaign.*`, `briefing.*`, `results.*`, `settings.*`,
`pause.*`, `hud.*`, `difficulty.*`, `medal.*`, `unit.*`, `building.*`, `mission.m<N>.*`,
`scenario.<id>.*`, `<missionId>.*` for mission content, `achievement.*` (M6), `codex.*` (M6),
`tutorial.*` (M3), `dialogue.*` (M5).

## Completeness check

`scripts/check-i18n.py` (also the `IronfangLocalization` ctest) fails when:

* one of the nine language tables is missing;
* a key used as `tr("...")` in `app/**/*.qml|js`, or as a mission text key, is missing from `en`;
* `en` and another language have different key sets (missing or stray keys);
* a translation is empty or its `{placeholders}` differ from the English ones;
* the enumerated dynamic keys (`difficulty.<name>`, `medal.<name>`, `unit.<type>`,
  `building.<type>`, campaign `titleKey`/`taglineKey`) are missing.

Run it by hand: `python3 scripts/check-i18n.py`.

Translations were written for this build and should be reviewed by native speakers before release.

## Not yet localized (tracked for M7)

Flash messages built inside `IronfangGame.qml` (order feedback such as "destination
unreachable", production refusals from `Production.js`), the asset showcase, and the web loading
shell (`web/index.template.html`). They are English literals today and will move to keys in the
commercial polish milestone.
