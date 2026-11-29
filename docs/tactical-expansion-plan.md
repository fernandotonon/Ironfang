# Combat, progression and the next chapter

## Direction

A persistent progression layer fits Ironfang, provided the basic army is dependable first.
Battle iron should keep paying for recruitment and construction. A separate campaign currency,
**Clan Renown**, should reward accomplishments and let players specialize their favourite
classes. Keep existing per-mission unit veterancy separate from this campaign system.

The next chapter can follow newly crowned Rukhar moving the clan to a new home. Gorvak is
already fallen in the existing story; escorting Rukhar avoids contradicting that history.
The comedy comes from transporting a supposedly majestic royal household alongside Grizzle's
repair ledger, supplies and an anvil nobody admits packing. Threats and objectives stay clear.

## First implemented pass — 2026-11-09

- Fixed completed movement leaving units in `move`, which prevented automatic engagement.
- Combat units strike hostiles already in reach during a move without abandoning an explicit
  move/retreat destination. Workers retain explicit combat and gathering orders.
- **Attack-move**: select soldiers, press **R** (remappable), then click a destination. The HUD
  also exposes the command. Right-click/Escape cancels targeting. Soldiers engage threats and
  continue their route after combat; workers in mixed selections move normally.
- **Escort**: select soldiers and right-click a friendly unit. They follow, defend it and return
  to it instead of pursuing an ambush indefinitely. A dead/lost charge clears the order.
- Nearby idle allies assist attacked comrades; explicit focus-fire and movement orders take
  precedence. Acquired targets are checked for hostility after ownership changes.
- Enemy defenders patrol local walkable positions and respond to nearby fighting. Leashes
  return them home. Patrols do not draft named wardens or abandon mission regions for raids.
- Mission wave intervals/growth now apply alongside difficulty. Busy production queues no
  longer skip recruitment rotations or consume a bonus ogre without producing it. Raids wait
  for their intended squad size; campaign reinforcements account for existing defenders.
- Earlier first-wave pressure in M2 and M5–7. M1's teaching script and M3's authored preparation
  phase remain. This is an initial tuning pass, not evidence of final difficulty balance.
- Checkpoint version 2 saves escort references, patrol state and reinforcement eligibility.
  Campaign records/settings remain schema 1. Old battle snapshots are incompatible; mission
  continuation can still restart the last mission.

Regression coverage uses the same tactical module as the live game, plus the actual unit
arrival method. `--autotest-tactics` isolates a lane in Mission 2 and tests movement, contact
combat, escort checkpoint restoration and attack-move through real navigation/combat. It
uses transient saves and is an acceptance scenario, not a balance playtest.

## Next implementation: Clan Renown

This is a proposed feature, not implemented UI or currency yet.

| Rule | Proposed behaviour |
|---|---|
| Rewards | Best medal per campaign mission: Iron 1, Steel 2, Gold 3 Renown |
| Replays | Award only the improvement over the previously credited medal; no repeat farming |
| Existing saves | Derive already earned Renown from recorded best medals, so completed campaigns receive credit |
| Spending | Three ranks per class, costing 1/2/3 points; seven missions provide at most 21 points |
| Workers | Up to 15% faster gathering (5% per rank) |
| Warriors | Up to 15% more maximum health |
| Archers | Up to 12% shorter attack cooldown (4% per rank) |
| Ogres | Up to 15% more damage against structures |
| Respec | Free redistribution between missions; experimentation should not require grinding |
| Battle saves | Freeze the active loadout in the checkpoint; menu purchases apply to the next fresh mission |
| Records | Record the loadout with results; retain an unmodified challenge option for comparable medals |

These values are starting hypotheses. Verify each build can finish the campaign without
purchases, compare specialist builds and prevent compounded bonuses from trivializing
Warchief. Show earned, spent and available points clearly. Never take earned progression
away because the player loses a mission. Buying disposable soldiers with persistent points
would make retries punitive; permanent, capped training is the better first version.

Exit gate: rewards are idempotent across replay/save/load, purchases and refunds cannot
create points, old progress receives correct credit, and all upgrades have readable effects
and translations. Playtest before adding more upgrade ranks or currencies.

## Garrisoned defensive towers

This is proposed construction/garrison work; current enemy watchtowers still use their
existing firing rules.

- A worker places a watchtower on a valid footprint. Start with 150 iron, a 12-second build
  and a limit of three player towers. Validate placement, resources and builder access before
  charging; prevent footprints from sealing mandatory escort exits. Show build progress,
  cancellation/refund and invalid-placement feedback.
- An empty player tower cannot shoot. Up to three archers walk to its entrance to occupy
  it. Each contributes its own damage/cooldown and uses a shared elevated range of about 9 m.
  Existing archer upgrades/veterancy should apply once, not twice.
- Display occupied slots, archer health and an unload command. Entering is not a heal or an
  instant teleport. Garrisoned units leave ground collision/selection/target acquisition,
  but remain real living units with stable IDs and experience.
- Unloading needs safe nearby cells. Define and show destruction consequences; the preferred
  prototype ejects surviving archers injured into valid cells, with no silent unit deletion.
- Convert enemy towers to visible authored crews when this system ships, so the rule is
  understandable on both sides. Siege units become a deliberate counter to concentrated
  archers. Verify projectile obstruction/visibility around fortifications as part of this pass.
- Save construction progress, occupants, pending entry orders and ammunition cooldowns.
  Test full towers, interrupted boarding, owner changes, blocked exits and destruction.

Reuse the existing watchtower and archer models for the prototype. Only request new meshes
if visual inspection proves the current tower cannot clearly show its occupants.

## New chapter: moving the clan

Build one replayable caravan scenario before committing to a long story expansion.

1. **The Royal Relocation** — escort Rukhar to the next settlement. Introduce follow/guard,
   a visible route, rally/rest points and optional scouting. The new escort command provides
   the underlying army control; do not force the player to issue every soldier's move.
2. **Grizzle's Very Reasonable Manifest** — protect a supply caravan. Choose a safer long
   road or shorter exposed pass; pause the caravan, repair it with iron and decide which
   optional cargo to save. Ambushes must have scouts, landmarks or warnings.
3. **A Place to Put the Crown** — establish the new settlement, occupy towers and defend
   arriving wagons. Combine economy, mobile escort and prepared defenses in a chapter ending.

Avoid repeating “walk slowly down one corridor.” Give escort missions route choices,
checkpoints, ambush response, repair decisions and optional objectives. The caravan should
wait at meaningful points and explain what resumes it. The royal escort actor should follow its route and defend in place rather than chase enemies;
the player-controlled escorts handle pursuit. Do not make the player babysit
unresponsive allies or hunt the last stationary enemy for victory.

Potential new assets after the prototype: an intact cargo wagon, a distinguishable royal
wagon/banner and an animated draft animal. The existing broken cart is suitable scenery,
not a finished working caravan. Preserve the current iron/brass/orange visual direction;
source images can be generated once these vehicle roles and camera silhouettes are settled.

## Delivery order and acceptance

1. **Combat/AI foundation:** implemented pass above; real movement/combat checks and campaign
   regression, then human difficulty playtesting. Check small-window/touch command feedback.
2. **Renown:** save-safe rewards, bounded upgrades, camp UI, localization and no-upgrade tests.
3. **Construction/garrison:** placement, crews, counterplay and snapshot lifecycle tests.
4. **Caravan prototype:** one route-choice escort with warnings, checkpoint and loss/retry.
5. **Chapter story/art:** expand only after the caravan is enjoyable, then add the king escort
   and settlement finale around that tested standard.

Do not hide weak AI behind permanent stat inflation. Measure first-time objective completion,
manual commands needed to get an army to react, pursuit distance, idle enemy time, mission
loss rate and battle performance. Automated acceptance establishes behaviour, not fun.

## Verification record

- Desktop and multithreaded WebAssembly builds succeed; all 25 configured CTest entries
  pass, including 15 tactical regression cases and the actual unit-arrival method.
- Native and browser `--autotest-tactics` exercise arrival, contact combat, escort following,
  stable escort references through checkpoint restoration, and resumed attack-move routing.
  Stage timing uses simulation time so scene reload does not cause a false browser failure.
- Existing later-campaign acceptance completes four victories and four defeats (M4–7),
  including fortifications, rescue, captured ownership, checkpoint and ending transitions.
- Native and browser Mission 1 end-to-end acceptance earn Gold, retain all workers, complete the
  tutorial and unlocks Mission 2. The accelerated harness now reacts once per simulated
  second, rather than leaving workers exposed for eight simulated seconds between orders.
- Development-machine movement stress scene: 41 units at 120 FPS, 2.25 ms simulation step.
  This is not a low-end-device or large-combat guarantee.
- 304 localization keys across nine languages pass completeness, placeholder and JavaScript
  syntax checks. Enlarged Portuguese UI at 960×640 has a separate tutorial/objective layout
  and no selection-panel boolean warning.

[Large-text command UI](screenshots/tactics-large-ui.png) ·
[Engine acceptance scene](screenshots/tactics-orders.png).

These checks do not establish human difficulty balance or replace first-time-player testing.
