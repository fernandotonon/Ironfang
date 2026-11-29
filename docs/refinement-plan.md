# Ironfang refinement assessment and delivery plan

Assessment date: 2026-11-08. This plan updates the delivery order in
`broken-crown-plan.md`; it does not claim its unfinished milestones are complete.

## Assessment

Ironfang has the foundation of a micro-RTS, but the player-facing experience still
resembles a vertical slice. Better models and translations improve individual parts;
the remaining work is to connect those parts into a readable world, a relationship
with its characters, a varied campaign, and a satisfying conclusion.

The highest-value next deliverable is a fully refined Mission 1, followed by a pass
over Missions 2–3 and then the campaign ending. Adding all the planned modes before
establishing that quality standard would multiply unfinished presentation work.

This assessment uses source inspection, existing design documents, and the saved
`smoke-m1_embers.png` screenshot. That screenshot predates the latest regeneration
and is evidence of layout/composition only, not the current models' quality. No fresh
interactive playthrough, asset animation review, or current performance benchmark
was performed. Gameplay feel and balance remain playtest questions.

## Verified gaps

| Area | Evidence in current source | Player consequence | Priority |
|---|---|---|---|
| Selection identity | `app/Hud.qml` draws a colored rectangle and initials; `config/assets.js` stores portrait colors | Selection lacks recognizable unit/building imagery | P0 |
| Battlefield identity | `GameWorld.qml` uses one constant-color ground rectangle and an 8 m grid, with two directional lights | Models stand on a test surface rather than in a place | P0 |
| Story delivery | `IronfangGame.qml` routes `showDialogue` through `flash()` | Characters have no screen presence; dialogue shares temporary notification space | P0 |
| Campaign completion | `missions/campaign.js` contains definitions for 1–3; 4–7 are null | The campaign has no playable resolution | P0 for complete release |
| Presentation continuity | `Frontend.qml` has a mission list and illustration fallback; asset requests document missing portraits and most briefing art | Menus and mission transitions expose unfinished content | P1 |
| Tactical promises | `unlockAbility` and `activateCheckpoint` log messages; `revealArea` is a no-op | Planned mission mechanics cannot yet be assumed available | P1, where missions need them |
| Mode promises | Survival and Codex are disabled; results can announce Survival unlocked | Rewards promise an unavailable experience | P0 consistency fix |
| Settings completeness | Save defaults include many options; frontend exposes a subset; `applySettings()` applies language/audio | Saved fields do not prove working accessibility/display/control features | P1 |
| Sound identity | `AudioController.qml` has synthesized cues and one ambient loop; browser audio bridge exists | Basic feedback exists, but character and location identity need an audio pass | P1 |
| Persistence | Save schema stores campaign records/settings, not a live battlefield snapshot | Continue is campaign progress, not mid-mission resume; checkpoints need an explicit design | P1 for longer missions |
| Documentation | Older checklist still describes placeholders, old difficulty labels, and earlier startup behavior | Old green milestone reports cannot establish current release readiness | P1 |

Localization is a strength to preserve: the current checker reports **208 keys,
9 languages, 202 referenced keys, zero problems**. Key coverage does not establish
translation quality, readable wrapping, font coverage, or natural character voices.
The older two-language scope should be updated to match the nine-language build.

## 1. Make selection and commands immediately readable

Use static images rendered from the current models for unit and building icons.
This keeps the UI consistent with the regenerated assets and avoids a second animated
3D scene just for the HUD. Reserve illustrated portraits for named story characters.

Deliverables:

- Add an `icon` URL alongside the existing portrait color fallback in the asset registry.
  Produce four unit icons and icons for selectable structures/resources; include a
  distinct disabled Foundry state where useful.
- Show icon, localized name, health, role, and current activity in the selection panel.
  Use icons with counts for mixed groups and allow choosing a subgroup.
- Reuse unit icons in production buttons and queue slots. Show progress, queue capacity,
  cancellation/refund behavior, and a specific reason when production is unavailable.
- Establish consistent command icons, hover help, keyboard hints, selected/pressed/disabled
  states, and adequate touch targets. Essential information must also work without hover.
- Rework the fixed-width bottom panels and crowded top row into responsive layouts.
  Prioritize resources and urgent objectives; keep the mission title secondary.
- Add a small tactical minimap with camera position, friendly/enemy markers, resource
  sites and objective pings. Prototype after the core selection layout is stable.

Acceptance: every selected gameplay type has recognizable imagery; a new player can
identify the selected unit and its current job; long localized labels do not overlap
other controls at supported desktop and touch sizes. State uses shape/text as well as color.

## 2. Give Karag Vorn a sense of place

Keep the playable surface flat initially so the existing navigation stays reliable.
Create depth through surface variation, scenery, lighting and composition before
committing to terrain elevation or a new navigation system.

Deliverables:

- Replace the visible grid with ash/stone ground variation, worn paths, ore stains,
  scorched earth and foundation patches beneath buildings. Keep the grid as a debug option.
- Build three reusable environment palettes: ruined Ironfang settlement, occupied mining
  region, and exposed industrial Foundry. Later reuse them in Ashlands and Bloodmaw territory.
- Compose scenery in clusters with purposeful empty space: routes, ruined walls, slag piles,
  carts, banners, dead ironwood and mining debris. Frame map edges with distant silhouettes
  so the battlefield does not visibly end at a rectangle.
- Add restrained forge glow, smoke, dust, sparks and steam; tune warm/cool lighting and
  contact grounding with measured shadow or inexpensive fallback options.
- Separate decorative objects from blockers in mission data. Decorative scatter should
  neither intercept orders nor silently alter the navigation grid. Use fixed seeds.
- Establish one recognizable landmark per mission and distinct friendly/enemy motifs.

Acceptance: routes, enemies, workers and deposits remain readable at normal zoom;
three missions are distinguishable in screenshots; new clutter causes no pathing traps;
performance and download size are measured against a baseline before approving effects.
Treat the historical 40-unit web benchmark as a starting workload, not a current guarantee.

## 3. Put characters on screen and make the story happen during play

Keep the existing Broken Crown premise. Its missing element is dramatization:
the player needs someone to care about, a visible enemy intention, and consequences
for the actions they perform. More briefing paragraphs alone will not provide that.

Use a portrait dialogue panel near the lower side of the screen, clear of selection
and commands: expressive bust, speaker name, concise subtitle, advance control and log.
Start with Rukhar and the goblin foreman; add the antagonist and ogre matriarch when
their missions arrive. Gorvak can initially appear in a briefing memory illustration.
Two or three expressions per recurring speaker are enough for the first pass.

Technical delivery:

- Add `config/characters.js`, a pure `scripts/Dialogue.js` queue, and a `DialoguePanel.qml`.
  Keep existing mission `showDialogue` actions and route them into the queue.
- Give lines stable ids, speaker ids, localization keys, optional expression, priority,
  blocking policy, and optional camera target. Extend format validation and localization
  checks for the new fields.
- Separate dialogue from combat warnings and tutorial instructions. Queue simultaneous
  lines, expire obsolete ambient remarks, and ensure urgent warnings remain visible.
- Pause for essential introductory exchanges; allow short combat barks without blocking
  orders. Offer instant text, manual advance, replay/log, and skip. Skipping must never
  skip objective changes, unit spawns, or rewards.
- Persist seen narrative using the existing field; explicitly decide replay behavior.
  Subtitles are the baseline. Voice acting and animated talking heads can follow later.
- Implement actual text size/speed controls and reduced motion before exposing them as
  supported settings. Long translations must fit without racing a fixed timeout.

Proposed story beats, to be developed against the existing outline:

| Mission | Emotional/gameplay purpose | On-screen delivery |
|---|---|---|
| 1 | Save people and relight the clan's forge | Rukhar arrives with survivors; foreman identifies the cold forge; first iron restores hope; scouts threaten workers; victory commits to reclaiming the mine |
| 2 | Understand what occupation costs | Mining debris and guards establish exploitation; foreman reacts to reclaimed sites; an enemy order introduces the larger threat |
| 3 | Protect what the player rebuilt | A quieter preparation exchange, escalating warnings, then a personal response to the final assault; a survivor points toward prisoners in the Ashlands |
| 4 | Choose solidarity over a simple advance | Rescue and escort encounters reveal survivors' losses; environmental clues foreshadow the stronghold |
| 5 | Earn the ogres' allegiance | Matriarch gets a motive and a rescue exchange; siege gameplay pays off that alliance; antagonist is named and characterized |
| 6 | Turn survival into a deliberate counterattack | Phase transitions carry short exchanges; checkpoints respect completed story beats |
| 7 | Resolve the betrayal and the crown's meaning | The commander confronts Rukhar's goal; final battle resolves the military threat; illustrated epilogue shows the restored crown retaining its fracture |

### Comedy direction (user preference)

Make this a character comedy about rebuilding a clan. Rukhar believes he is living an
epic; the goblin foreman is trying to keep its workers paid and its machinery running.
Their relationship is the core of the story. Preserve real stakes for the survivors
so victory and the ending still have emotional weight.

- **Rukhar:** sincere, ceremonious, prone to speeches at inconvenient moments. He learns
  that leadership includes listening to the people doing the work.
- **Foreman:** practical, dry, protective of the workers; punctures grand statements with
  concrete problems. Give the foreman agency and loyalty, not just punch lines.
- **Bloodmaw commander:** obsessed with intimidating titles, monuments and elaborate
  military announcements; increasingly irritated by mundane failures in his own operation.
- **Ogre matriarch:** perceptive and economical with words; sees through everyone's
  pretensions. Avoid making size or lack of intelligence the entire joke.

Proposed Mission 1 exchanges (draft English, to be adapted into all nine languages):

> Rukhar: “From these ashes, our clan shall rise!”
> Foreman: “After we fix the furnace. Ashes are what it makes when it works.”

On the Foundry restarting:

> Rukhar: “Hear it roar! The heart of Ironfang beats again!”
> Foreman: “That knocking is new. Let's call it a heartbeat for now.”

After repelling the scouts:

> Rukhar: “Tell Bloodmaw that Ironfang bows to no one!”
> Foreman: “And tell them we'd like our carts back.”

Connect recurring jokes to the campaign: the missing carts become an actual discovery
at the occupied mine; the foreman's repair ledger grows with each victory; an early
argument about the crown's repair returns in the epilogue, where leaving the fracture
visible expresses Rukhar's growth. Keep the original ending's meaning intact.

Delivery rules: one short comic exchange per major beat; occasional contextual barks
with cooldowns and variation; no repeated joke every time a worker deposits iron.
Combat warnings, controls and objectives stay literal and clear. Do not delay an order
or conceal a hazard to land a punch line. Give worker losses and rescue scenes room
to breathe. Use situational humor that translators can adapt rather than relying on
English puns, topical references or internet memes. Record each joke's intention in
localization notes, and playtest whether it is amusing after several retries.

Validate the tone with a short Mission 1 script and portrait expressions before writing
the whole campaign. Ask players which characters they remember and whether the banter
helps or distracts; test comprehension and timing alongside humor.

Acceptance: a new player can explain who they command, what was lost, why the first
mission matters, and what they are trying to achieve next. Tutorial, warnings and
story never compete for the same text slot. Essential dialogue remains accessible.

## 4. Finish the playable arc and remove broken promises

Write a mission beat sheet before building each remaining level: objective sequence,
map landmarks, enemy behavior, dialogue, optional goals, failure conditions and ending.
Vary the existing systems through resource control, defense, escort, rescue and siege.

Implement repair, gates, rescue/team transfer, hazards and checkpoints only as needed
by that sequence. Validate event ordering and navigation when gates open or entities
change owner. A tower model needs actual defensive behavior before being presented
as a functional fortification. Assess abilities individually; veterancy can wait until
the campaign and feedback are proven.

Settle Rukhar's gameplay role: currently he is a tagged warrior in Mission 1. Define
whether he is a narrative representative or a persistent essential unit. Communicate
any special survival rule before it can cause defeat; avoid inventing a hero system
unless playtesting establishes a need.

For the complete release, deliver Missions 4–7 and the epilogue. For a smaller demo,
clearly finish the three-mission chapter with a real end screen. Do not present its
boundary as an unfinished unlock. Either implement promised Survival rewards or remove
those announcements until the mode ships. Keep Classic Siege as the regression scenario.

Define checkpoint persistence separately from campaign records. Include mission id,
format/version and compatible state restoration; test restart, loading failures and
old saves. Surface save failures to players instead of relying only on console warnings.

## 5. Sound, feedback and release trust

Improve attack timing, impacts, death readability, building damage/destruction and
production completion. Audit regenerated rigs for foot sliding, facing, weapon alignment,
clip seams and silhouette at gameplay zoom. Source files existing does not prove that
equipment is correctly attached or animations work in the shipped build.

Add distinct menu/mission ambience, combat escalation, objective stingers and restrained
unit acknowledgments. Verify browser first-interaction audio unlock and slider behavior.
Preserve clear cue priorities so repeated attacks do not obscure warnings or dialogue.

Audit every visible settings control end to end, including pause → settings → return.
Add input rebinding and readable UI scaling; retain non-color team indicators. Refresh
the manual checklist and asset inventory against the current build. Test cold browser
load, cache update, focus loss, low-end performance and progress persistence.

## Delivery sequence and gates

| Phase | Concrete outcome | Exit gate |
|---|---|---|
| A — Establish baseline | Fresh desktop/browser captures; gameplay/asset audit; updated checklist; scoped Mission 1 beat sheet and visual style | Known bugs and current timing/FPS/download measurements recorded |
| B — Refined Mission 1 | Selection/production icons, responsive core HUD, Rukhar/foreman dialogue, environment pass, intro/outro and feedback | Five first-time players attempt M1 unaided; target at least four complete it and can explain its story/objective |
| C — Refined opening chapter | Apply style to M2–3; mission landmarks, tactical map, distinct pacing, consistent settings and chapter ending | All three playable on each difficulty; no misleading unlocks; desktop/browser save and localization passes |
| D — Complete campaign | Needed tactical systems, M4–7, checkpoints, finale and epilogue | End-to-end campaign run; every mission's victory/defeat/optional outcomes tested |
| E — Release refinement | Audio/animation/accessibility pass, balance, packaging, licenses and regression fixes | No visible placeholders or nonfunctional controls; agreed performance targets met on named devices |
| F — Optional expansion | Survival, achievements, statistics, Codex, additional scenarios | Each addition independently complete and tested before becoming visible |

These are scope gates, not calendar estimates. Estimate Phase B after the baseline
audit and a single finished icon/dialogue/environment example establish production cost.
The older roadmap puts narrative presentation in M5 and much polish in M7; move their
Mission 1 portions into Phase B so the quality standard is proven early. Keep optional
mode work behind campaign completion. If retaining the full older commercial scope,
Phase F becomes required before that broader release is advertised.

## Verification strategy

Assessment checks: the existing desktop build's configured CTest suite passed **24/24**
on 2026-11-08 when run with access to macOS services. The initial sandboxed run had a
display-service failure and sound file-watcher failures; both passed in the unrestricted
rerun. This was not a fresh rebuild and does not establish current gameplay balance.

- Keep existing rule, mission, tutorial and save tests. Add meaningful tests for dialogue
  ordering/skip behavior, new mission conditions, checkpoint restoration and event ordering.
- Run the nine-language checker whenever content changes, plus visual checks for long
  labels and non-Latin text. Review translation voice with fluent readers where available.
- Inspect UI at 1280×800, a smaller supported window and touch landscape; choose and
  document minimum supported dimensions based on actual usability.
- Exercise production, mixed selection, dialogue during combat, pause/settings, restart,
  victory/defeat, and progress restoration in desktop and HTTP-served browser builds.
- Measure the same battle before/after map and effects changes. Record frame time,
  loading transfer, memory and target hardware; do not extrapolate from historical FPS.
- In first-time playtests record completion, confusion, idle time, missed warnings,
  story comprehension and retry behavior. Fix observed friction before adding systems.

The first implementation batch should be deliberately narrow: **recognizable selection
and production icons, Rukhar/foreman portrait dialogue, and a composed Mission 1 map**.
Together these directly address the most visible gaps while establishing reusable
patterns for the rest of the game.

## Implemented refinement pass — 2026-11-09

The campaign now contains seven authored missions and an illustrated epilogue. The new
missions cover named-worker escort/rescue, telegraphed steam hazards, Brakka's rescue,
destructible gates, attacking watchtowers, captured reinforcement bases, supply posts and
Varkul's final defence. Existing models supply the environmental detail and fortifications.
No additional 3D source images are required for this pass.

Presentation includes nineteen model-rendered selection/production icons, mixed-selection
shortcuts, a live production queue, composed terrain and paths for all missions, contact
shadows, decorative rock boundaries and an interactive tactical map. Camera distance is
16–44 m, starting at 30 m; Home restores a useful view, including escort missions without a base.

Rukhar, Foreman Grizzle, Brakka and Varkul have matching illustrated portraits. Dialogue is
queued separately from combat notices, supports advance/back/dismiss/history, and records
seen lines. Comic exchanges keep objectives literal. Mission illustrations and the ending
share the same visual direction; original PNGs and exact prompts are preserved in
[portrait-art-direction.md](portrait-art-direction.md).

Warrior Guard, archer Focus, ogre Ground Smash and worker Repair are functional, with
cooldowns, contextual feedback and mission gating. Campaign units earn two veterancy ranks.
Phase checkpoints preserve entity state, orders, gates, ownership, queues, projectiles,
objectives, AI, dialogue and camera. Compatible checkpoints can resume from menu/pause;
defeat preserves them and victory clears the completed mission's checkpoint.

Settings include persisted key remapping with conflict swapping, camera/zoom sensitivity,
text scaling and high-contrast selection. Frontend pages scroll at smaller window sizes.
Unfinished Survival/Codex menu entries and nonfunctional settings have been removed from
visible flows. Optional expansion systems remain outside this campaign delivery.

Browser startup now bounds asset requests to six workers and installs bytes before Qt starts,
with explicit load errors. Automated runs use transient saves unless an isolated save location
is explicitly supplied, protecting the player's campaign during checks.

### Verification and remaining release work

- Desktop and multithreaded WebAssembly builds succeed; **25/25 CTest entries pass**.
- Nine-language completeness/placeholder checks pass. Fluent editorial review is still needed.
- Native and browser campaign acceptance exercise M4–7 victories and defeats, rescue/gate/
  capture transitions, checkpoint restoration and the epilogue. These tests force selected
  events; they do not establish combat balance or unaided player comprehension.
- An isolated save survives an application restart with resources, veterancy, gate destruction
  and captured ownership intact.
- Portuguese UI captures at 960×640 and 125% text scale cover menu, campaign, briefing,
  settings, pause and results. English captures cover portraits, selection and production.
- Detailed finale-map stress capture: **41 units, 120 FPS, 1.87 ms simulation step** on the
  development machine. This is not a low-end/mobile performance guarantee.
- Final browser campaign acceptance has no fatal console errors and transfers **92.6 MB**
  cold. Earlier opening smoke measured 60 FPS. Download size remains a release optimization task.

The authored campaign and requested refinement systems are implemented. Release gates still
include first-time-player testing, difficulty/mission balance, audio and animation polish,
fluent translation review, smaller-device testing, download-size reduction and license/
packaging review. Survival, achievements, statistics and Codex remain optional future scope.

Review captures: [dialogue](screenshots/refined-dialogue.png),
[production](screenshots/refined-production.png),
[finale battlefield](screenshots/refined-finale-battle.png),
[browser epilogue](screenshots/refined-epilogue.png).

### Skirmish and store media follow-up — 2026-11-09

Classic Siege now has its own generated briefing illustration, verified through the actual
browser menu → Skirmish flow. The four character icons were recaptured from the current
runtime rigs with an additional 180° rotation in icon capture only; structures retain their
orientation. This replaces thumbnails captured before the current rig imports.

The store footage captures actual Mission 5 gameplay: mining/production, the warden fight,
Brakka's rescue, Varkul's reply, and the gate assault/Ground Smash. Ordinary game commands
control the capture; enemies are defeated by the combat system. The 25.2-second edited loop
has a 960×540 GIF, 640×360 compact GIF and 1280×720 MP4; the complete take is retained as an
MP4 master. See [media files and reproduction steps](../marketing/steam/README.md).

Capture review also fixed ability-button sizing for long effect text, the remapped Stop key
label in all languages, and rescued-cage visibility. Desktop/WebAssembly builds and the
25-entry test suite pass; nine-language checks report zero problems. No publication or store
upload was performed.

### Latest asset refresh — 2026-11-09 evening

Recaptured all nineteen UI icons from the updated runtime models, verified front-facing
characters and every icon/type pairing. Removed the obsolete additional capture rotation
for the current rigs and moved loader refresh to `current` changes, preventing a stale
model from being saved under the next type's label. Generated a new 600-frame Mission 5
recording and replaced both store GIFs, the edited MP4, full master and poster. Current
cut points and source/output hashes are in `marketing/steam/capture-manifest.json`.
Desktop and wasm builds succeed, 25/25 tests pass, and the browser gameplay smoke passes.

### Tactical foundations follow-up

The combat responsiveness and active-defender pass is implemented. Persistent Clan Renown,
garrisoned construction and a royal/caravan story chapter are scoped as subsequent work in
[tactical-expansion-plan.md](tactical-expansion-plan.md), with explicit reward, save, counterplay
and mission acceptance rules. These proposed systems are not yet advertised as live features.

### Mission 3 elimination soft lock — 2026-11-10

Destroying the northern fortress before its waves launched stopped recruitment while the
mission still required five completed waves and a leader that would never spawn. Mission 3
now accepts fortress destruction plus elimination of all remaining enemy units, provided
both friendly buildings survive. The original five-wave/leader route remains available.
Overlapping waves cleared together now each receive completion credit once. Mission logic
stops immediately after an explicit end result, preventing late wave/leader processing.

Eight new rule regressions and `--autotest-m3` cover early victory on all three difficulties,
live survivors, queued flanks, overlapping waves, protected-building loss and normal defense.
All 25 CTest entries pass; desktop and browser acceptance pass all eight engine scenarios.
The alternate objective/briefing and generic victory text are updated in nine languages
(305 keys, zero localization/syntax problems). These are local builds, not a publication.

### Dialogue interaction follow-up — 2026-11-10

Outside presses now dismiss the dialogue and pass through to the intended battlefield or
HUD control. The Dialogue button toggles history without an outside-click reopening race.
Back availability follows the displayed history index, so the first/only line has no Back
button. Closing replay does not re-complete already seen narrative lines. Queue/history and
Qt mouse-event regressions pass; the actual browser sequence confirms dismissal, reopening
without Back, inside clicks retaining the panel and right-click orders still reaching play.
