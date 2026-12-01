# Save format

Two independent JSON documents, each a single string under a key of the storage abstraction
(`app/Storage.qml`): **`progress`** (campaign, records, achievements, statistics) and
**`settings`** (user preferences). Shapes, defaults, parsing and migrations live in
`app/scripts/Save.js`; progression rules in `app/scripts/Campaign.js`.

## Storage

| Platform | Backend | Location |
|---|---|---|
| Desktop | `QtCore.Settings` (QSettings, `category: ironfang`) | platform-native: macOS `~/Library/Preferences/com.qtmesh-games.Ironfang.plist`, Linux `~/.config/QtMesh Games/Ironfang.conf`, Windows registry `HKCU\Software\QtMesh Games\Ironfang`. QSettings writes atomically (temp file + rename). |
| WebAssembly | `QtCore.Settings` → Qt's `WebLocalStorageFormat` | `window.localStorage` of the game's origin, synchronous. Cleared with site data; private windows do not persist. |
| QtMesh Games shell | `Storage.adapter = { read(key), write(key, text), remove(key) }` | the shell decides (cloud sync, Steam Cloud, per-profile folders). The game never sees the difference. |

Reads never throw: unreadable storage yields `null`, which `Save.parse` turns into a fresh
default document (logged as a warning). Writes report failure through `Storage.lastError`.

## `progress` (schema 1)

```json
{
  "version": 1,
  "savedAt": "2026-09-06T12:00:00.000Z",
  "campaign": {
    "completed": { "m1_embers": true },
    "upgrades": [ "deep_pockets" ],
    "best": { "m1_embers": { "warrior": { "medal": "gold", "time": 612.4, "optional": 1 } } },
    "lastMission": "m2_stolen_mine",
    "lastDifficulty": "warrior",
    "started": true
  },
  "tutorial": { "completed": false, "skipped": false },
  "survival": { "bestWave": 0, "bestScore": 0 },
  "achievements": { "unlocked": { "the_clan_survives": "2026-09-06T12:00:00Z" }, "progress": { "hammer_time": 3 } },
  "stats": { "units_produced": 41 },
  "seenNarrative": [ "m1.intro" ]
}
```

* `campaign.completed` — mission ids finished at least once (any difficulty). Unlocks derive from
  it (`Campaign.isUnlocked`: the first mission is open, each next one opens when its predecessor
  is complete). Scenarios (`classic_siege`) never appear here.
* `campaign.upgrades` — upgrade IDs in purchase order. Clan XP is derived from the seven
  campaign completion flags, less the cost of the purchased upgrades. Older saves get their
  first-clear credit from these same flags and default to no purchases. Reset Upgrades clears
  purchases and preserves clears.
* `campaign.best[mission][difficulty]` — best medal, then best time at that medal; optional
  objectives completed in that run. Skirmish scenarios record bests too.
* `tutorial`, `survival`, `achievements`, `stats`, `seenNarrative` — written by later milestones;
  the shapes are reserved now so no migration is needed for them.

Written automatically after every finished mission (`IronfangGame.endMatch`) and after
Reset Progress. Phase checkpoints now add a nullable `checkpoint` section. `app/scripts/Checkpoint.js`
uses battle snapshot version 2 and a mission/balance signature to reject incompatible snapshots.
Snapshots contain stable entity IDs and reconstructed references, queues, orders, combat
state, objectives, trigger state, economy/AI, dialogue, projectiles and camera. Later missions
save at authored phase boundaries. Defeat preserves a checkpoint; victory for that mission
and Reset Progress clear it. Resume is offered only for a compatible snapshot. Campaign
snapshots keep the battle's selected build, full-delivery count, scrap and banner state,
and warrior timers. A new attempt starts with the current campaign build.

Test flags use transient storage by default. `--save-location=file:///.../test.ini` explicitly
selects isolated persistent desktop storage for cross-process verification. Never point
acceptance tests at a player's normal preferences.

## `settings` (schema 1)

```json
{
  "version": 1, "savedAt": "...",
  "language": "pt_BR",
  "audio": { "master": 1.0, "music": 0.35, "effects": 0.8, "voice": 1.0, "muteUnfocused": true },
  "controls": { "cameraSpeed": 1.0, "zoomSensitivity": 1.0, "edgeScroll": true, "keyBindings": { "up": 87, "down": 83, "left": 65, "right": 68, "pause": 80, "home": 32, "ability": 81, "stop": 88 } },
  "accessibility": { "subtitles": true, "textSpeed": 1.0, "uiScale": 1.0, "reducedShake": false, "highContrastSelection": false, "colorBlindIndicators": false },
  "display": { "mode": "windowed", "preset": "high" }
}
```

`language: ""` means Auto: the QtMesh Games launcher language (`QTMESH_LANG` / `qtmesh_lang`)
if it names a supported language, otherwise the system locale (`pt*` → `pt_BR`, `de*` → `de`,
and the same for `ru`, `fr`, `pl`, `tr`, `es`, `it`), otherwise English. A saved code such as
`"pt_BR"` wins over both. Written whenever a setting changes in the Settings screen. Reset
Progress does not touch settings.

## Parsing rules (`Save.parse(text, kind)`)

| Input | Result |
|---|---|
| `null` / empty | fresh defaults, `ok: true`, `empty: true` |
| invalid JSON, non-object | fresh defaults, `ok: false`, `error` set, warning logged; the bad document is overwritten on the next save |
| `version` newer than the game | fresh defaults in memory, `ok: false`; the on-disk document is **not** overwritten until the player finishes a mission (documented limitation; M7 adds a backup copy) |
| older `version` | migrated step by step through `Save.MIGRATIONS[kind][version]`, then saved back |
| missing fields | filled from the defaults (deep); wrong-typed sections replaced |

## Adding a migration

1. Bump `Save.SCHEMA`.
2. Add `MIGRATIONS.progress[old]` / `MIGRATIONS.settings[old]` functions that transform the
   document to `old + 1` and set `version`.
3. Add a test in `tests/tst_save.qml` that feeds an old document and checks the result.

Visible settings currently implement language, audio, edge scroll, camera/zoom sensitivity,
key remapping, UI scale and high-contrast selection. Other stored fields are reserved and
are not advertised as functional controls. Key conflicts swap actions; Escape is reserved.

Tactical snapshots also store guard origins, patrol timers, reinforcement eligibility and
stable `escortTargetId` references. The combat-rule update invalidates earlier battle
snapshots; campaign medals, completion and preferences remain in the existing progress/
settings schema. Newly added key bindings are filled with free defaults for older settings.
