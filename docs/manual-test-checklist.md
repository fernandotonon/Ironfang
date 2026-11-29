# Manual test checklist

Tick every item on desktop **and** in the browser build served over HTTP before a milestone
is called done. Items marked *(M1+)* are not exercised by the Milestone 0 spike yet.

## Startup
- [ ] Desktop: `build-desktop/bin/ironfang.app` opens a 1280×800 window, ground + obstacles visible, one Orc standing at the centre, HUD top-left, no QML warnings in the terminal.
- [ ] Browser: `python3 scripts/serve.py deploy/multithread` → http://localhost:8080/ shows the Qt loading screen, then the same scene. Console has the boot banner and no red errors.
- [ ] Browser: `window.crossOriginIsolated` is `true` in the console (threads available).
- [ ] Browser refresh: reload → scene comes back, state reset, no stale-cache errors.
- [ ] Browser focus loss: switch tab for 30 s, come back → units still where they were / arrive normally, FPS recovers, no runaway catch-up.

## Mission (Milestone 1)
- [ ] Title → Start Match: the top bar shows "Destroy the Enemy Fortress (2500 HP)" and the objectives panel (top-left) lists it with an open marker; the HP figure follows damage.
- [ ] The intro message ("Send your goblins to the iron…") appears once at start; the wave warning appears (and the horn plays on desktop) on every enemy wave.
- [ ] Destroying the Enemy Fortress ticks the objective and shows the victory overlay with the mission's victory text; losing the Clan Fortress shows the defeat text.
- [ ] Play Again / Restart rebuilds the same mission: 19 buildings, 7 units, 150 iron, intro message again, objective open again.
- [ ] Easy / Normal / Hard still change wave growth and interval (enemy income), nothing else.

## Campaign shell (Milestone 2)
- [ ] Main menu shows Campaign, Survival (locked with the Mission 3 explanation), Skirmish (Classic Siege), Codex (later build), Asset Showcase, Settings, Credits; Exit only on desktop. Continue appears once a mission has been played.
- [ ] Campaign map lists 7 missions; only Mission 1 is open, later ones say which mission unlocks them; unauthored missions say "in development".
- [ ] Briefing shows title, placeholder illustration, description, objectives (optional marked), medal criteria that change with the difficulty, three difficulty buttons, best result if any; Begin Mission starts the match.
- [ ] Results screen after victory/defeat: medal, time, iron, produced/lost/defeated, buildings, optional, previous best, unlocks; Replay restarts, Campaign Map / Main Menu returns.
- [ ] Quit the app and relaunch: the medal and best time are still there (desktop: QSettings; browser: reload the page).
- [ ] Settings: switching to Português relabels every screen immediately; volume sliders change the desktop audio; both survive a relaunch; Reset Progress asks for confirmation and keeps settings.
- [ ] Pause menu: Resume, Restart Mission, Settings (and back to the pause menu), Quit to Menu (returns to the campaign map for campaign missions, otherwise the main menu).
- [ ] Story / Warrior / Warchief: start iron 240 / 150 / 105 in Classic Siege; enemy units hit softer/harder.

## Campaign missions 1–3 (Milestone 3)
- [ ] Mission 1: tutorial panel shows step 1/10; moving the camera, selecting Rukhar and moving complete steps 1–3 (in any order — steps already done are skipped); the ring marks the current world target; "Skip tutorial" hides it and the mission still plays.
- [ ] Mission 1: entering the outpost area completes "Locate"; 100 iron relights the Foundry (buttons become usable); two warriors queued/produced spawn the scouts; killing them wins; losing a worker fails the optional objective; all workers dead = defeat.
- [ ] Mission 2: clearing the guards from a mine adds 1/3; after 3/3 a 2-minute hold objective appears and the outpost sends raids; destroying the outpost (red box placeholder) wins; results show the 15-minute optional.
- [ ] Mission 3: 150 s countdown objective, waves target the Foundry, west flank ~20 s after wave 1, east flank later; after the 5th wave is beaten the ogre leader appears; killing it wins; foundry ≥ 50 % and ≤ 5 losses are resolved on the results screen.
- [ ] Completing Mission 3 unlocks Survival on the main menu (still marked as a later build) and Mission 4 shows "in development".
- [ ] Medal criteria in the briefing change with Story / Warrior / Warchief (time targets ×1.5 / ×1 / ×0.85).

## Camera
- [ ] W/A/S/D and arrow keys pan; speed feels constant when zoomed in vs out.
- [ ] Mouse wheel zooms toward the cursor; cannot pass through the ground; zoom-out stops at the map scale.
- [ ] Right-drag orbits; pitch clamps (cannot go below ~28° or over the top).
- [ ] Pan leash: panning far off the map springs back softly.

## Selection
- [ ] Left-click on an Orc selects it (gold frame on the ground, health bar appears).
- [ ] Left-click on empty ground clears the selection.
- [ ] Hover shows the thin hover frame; it disappears when the cursor leaves.
- [ ] Shift-click adds / removes a unit from the selection.
- [ ] Drag a rectangle: every unit whose body centre is inside gets selected; a tiny drag counts as a click.
- [ ] Esc clears the selection.

## Movement & navigation
- [ ] Right-click on ground with units selected: gold ring flashes, units walk (Walk clip), stop (Idle) at distinct nearby spots.
- [ ] Right-click with nothing selected: "nothing selected" message, no ring.
- [ ] Order a unit to the far side of the building at (30,22): it walks around it, never through it.
- [ ] Order a unit *onto* the building: it stops at the nearest reachable edge.
- [ ] Two groups crossing paths separate rather than overlap.
- [ ] Units cannot be pushed into the obstacle footprint.

## Animation
- [ ] Keys 1/2/3 (or HUD buttons) switch selected units to Idle / Walk / Attack immediately.
- [ ] 4 (Hit) and 5 (Death) play once; Hit returns to Idle, Death holds the last frame.
- [ ] Toggle "models" (M): placeholders and Orc models swap; selection/orders still work on boxes.

## Performance
- [ ] "to 40" button: 40 Orcs animate; FPS in HUD stays ≥ 30 on desktop and in the browser (record the numbers in `docs/feasibility-report.md`).
- [ ] "+20" to 60 units: still usable (report FPS).
- [ ] `F` toggles Clayground's PerfHud (render stats).

## Gathering & economy
- [ ] Select workers, right-click an iron deposit: they walk there, play Gather, carry a cube of iron back to the Clan Fortress, iron counter rises by 10 per trip, deposit's "Iron left" decreases.
- [ ] Deposit depletes: it fades, workers move to the next deposit or go idle when none is left.
- [ ] "Return iron" with a carrying worker sends it home; empty-handed workers ignore it.
- [ ] Right-click the fortress with carrying workers → they return.

## Production
- [ ] Select the Clan Fortress: a Goblin Worker button (50 iron) appears; select the War Foundry: Warrior 80 / Archer 110 / Ogre 280.
- [ ] Buttons disable when iron is short; clicking one deducts iron, the progress bar fills, "X ready" appears and the unit spawns at the rally point.
- [ ] Queue up to 5; Cancel refunds the last item.
- [ ] Rally: select the Foundry, right-click ground → a flag appears; new warriors walk there. Select the Fortress, right-click a deposit → new goblins gather there without orders; when that deposit is empty they pick the next. Right-click the building to clear the rally.

## Combat
- [ ] Right-click an enemy: units walk there and attack (Attack clip, red hit flash, enemy health bar).
- [ ] Archers fire visible arrows and keep distance; arrows to a dead target land harmlessly.
- [ ] Idle warriors auto-engage enemies within ~9 m and return after a leash of 16 m.
- [ ] Ogre deals ×2.5 to buildings.
- [ ] Killed units play Death, fade, and are removed; a dead target is dropped by attackers.
- [ ] Destroying the Enemy Fortress → Victory overlay with stats; losing the Clan Fortress → Defeat.

## Enemy & match flow
- [ ] First wave marches about 2 minutes in (message shown); later waves grow.
- [ ] P / Esc pause; Resume continues without a time jump.
- [ ] Play Again / Restart resets iron, units, buildings and camera without reloading the page.
- [ ] Easy / Normal / Hard change wave pressure.

## Touch (phone / tablet browser)
- [ ] Page fills the screen, no browser pinch-zoom of the page; the touch toolbar appears after the first tap.
- [ ] Tap a goblin → selected; tap an iron deposit → it gathers. Tap a warrior → selection switches. Tap the same lone unit → deselected.
- [ ] Army / Workers buttons select groups; tap ground → they move; tap an enemy → attack.
- [ ] One-finger drag on ground box-selects; two-finger drag pans; pinch zooms (no page zoom).
- [ ] Foundry selected + tap ground → rally flag; Fortress selected + tap deposit → new goblins gather there.
- [ ] Performance acceptable on the device (note FPS via the F key equivalent: not available - eyeball).

## Static deployment
- [ ] `deploy/multithread/` copied to a plain static host (GitHub Pages) loads with `coi-serviceworker.js` (one automatic reload on first visit), and assets (`.mesh`, `.png`, `.qad`) all load (no 404s in the network tab).
- [ ] Optional: the same QML + `assets/` next to the Clayground Web Runtime starter (`clayground-starter.zip`) — expected to fail on skeletal animation until the runtime links `QtQuick.Timeline` / `QtQuick3D.AssetUtils` (see feasibility report).

## Tactical pass (2026-11-09)

- Move a soldier next to a hostile, let it arrive, and confirm it engages without another click.
- Give a retreat move through contact: units may strike targets in reach, but keep moving.
- Press the configured Attack-move key (default R), click ground, and verify interception,
  combat and route resumption. Escape/right-click cancels targeting; holding R must not toggle it.
- Select soldiers and right-click a friendly worker. Move the worker; escorts follow and defend,
  then return after an ambush. Test worker death and checkpoint save/resume during escort.
- Confirm explicit focus-fire orders remain on their target, and captured allies stop being targets.
- Observe mine/warden defenders patrol locally without leaving their mission region. Attack a
  guard and check nearby allies respond; kite them beyond their leash and check they return.
- Observe a full reinforcement raid while static mission guards stay at their posts. Compare
  Story/Warrior/Warchief interval and squad growth, especially M3's authored wave growth.
- Review the tutorial alongside wrapped objectives at 960×640 and 125% Portuguese text scale.
- Balance-play all missions without upgrades; Renown/tower/caravan additions are still planned.

Automated acceptance: `--autotest-tactics` (transient saves); campaign state acceptance:
`--autotest-campaign`. These scripts do not replace unaided human playtesting.

## Mission 3 counterattack regression (2026-11-10)

- Destroy the northern fortress before the first wave, clear remaining troops and retain both
  friendly buildings: victory must occur without waiting for waves or an unspawned leader.
- Repeat after a raid launches: surviving enemy units must block victory until eliminated.
- Lose the Foundry or Clan Fortress while clearing enemies: the result must remain defeat.
- Keep the enemy fortress intact, repel five waves and defeat the assault leader: the original
  defensive victory route must still work. Overlapping cleared waves each count once.
- Verify the updated briefing/alternate objective and generic victory text in all languages.
- Automated state acceptance: `--autotest-m3` (transient saves, all three rush difficulties,
  live survivors, overlapping waves, protected-building loss and normal defense).

## Dialogue dismissal/history (2026-11-10)

- Click outside an open dialogue with either mouse button: close the panel and deliver that
  same input to the battlefield/HUD (selection, rally orders and pause must remain usable).
- Click inside the dialogue: retain the panel unless Next/Dismiss closes its last line.
- Use the Dialogue header button to close and reopen a single-message log: Back stays hidden.
- With multiple historical messages, Back hides at the first entry and returns on later ones.
- Replaying and closing historical messages must not emit live dialogue completion twice.

Regression coverage includes real Qt mouse events and a browser click sequence for outside,
reopen, inside and right-click dismissal. All 25 CTest entries pass; both builds succeed.
