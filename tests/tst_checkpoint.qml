import QtQuick
import QtTest
import "../app/scripts/Checkpoint.js" as Checkpoint
import "../app/scripts/Mission.js" as Mission
import "../app/scripts/Objectives.js" as Objectives
import "../app/scripts/Triggers.js" as Triggers
import "../app/scripts/EnemyAI.js" as EnemyAI
import "../app/missions/m6_traitors_gate.js" as M6
TestCase {
    name: "Checkpoints"
    function test_snapshot_contains_values_and_stable_references() {
        const building = {entityId: 1, typeId: "clan_fortress", tag: "home", team: "player", x: 10, z: 10, hp: 2000, maxHp: 2500, alive: true, queue: {items: ["goblin_worker"], progress: 2, maxLength: 5}}
        const unit = {entityId: 2, typeId: "goblin_worker", tag: "worker", team: "player", x: 18, z: 10, hp: 45, maxHp: 45, alive: true, target: building, escortTarget: building, guardOrigin:{x:18,z:10}, patrolIndex:2, gatherNode: building, stats: {hp:45, speed:3.4, damage:3}, experience: 3, abilityCooldown: 12, path: [{x:19,z:10}]}
        const loaded = Mission.load(M6.mission, "warrior")
        const game = {missionDef: M6.mission, currentMissionId: M6.mission.id, difficulty: "warrior", matchTime: 123, economy: {iron: 250, gathered: 100, spent: 50}, enemyAI: EnemyAI.create(Mission.enemyConfig(loaded), "warrior"), units: [unit], buildings: [building], projectiles: [], objectives: Objectives.create(loaded.objectives), triggers: Triggers.create(loaded.triggers), nextEntityId:3, tutorial:null}
        const snapshot = Checkpoint.capture(game, "forward", {px:10,py:0,pz:10,pitch:52,yaw:0,distance:30}, {pending:[],history:[],index:-1})
        verify(Checkpoint.validate(snapshot, M6.mission))
        compare(snapshot.units[0].targetId, 1)
        compare(snapshot.units[0].escortTargetId, 1)
        compare(snapshot.units[0].patrolIndex, 2)
        compare(snapshot.units[0].gatherNodeId, 1)
        verify(snapshot.units[0].target === undefined)
        unit.path[0].x = 50; building.queue.items.push("goblin_worker")
        compare(snapshot.units[0].path[0].x, 19)
        compare(snapshot.buildings[0].queue.items.length, 1)
        const restored = {}
        Checkpoint.applyFields(restored, snapshot.units[0], Checkpoint.UNIT_FIELDS)
        compare(restored.abilityCooldown, 12); compare(restored.experience, 3)
        snapshot.units.push(snapshot.units[0])
        verify(!Checkpoint.validate(snapshot, M6.mission), "duplicate entity ids rejected")
    }
    function test_changed_mission_or_unknown_format_cannot_resume() {
        const signature = Checkpoint.signature(M6.mission)
        const changed = Checkpoint.clone(M6.mission)
        changed.player.iron++
        verify(Checkpoint.signature(changed) !== signature)
        verify(!Checkpoint.validate({version:99}, M6.mission))
        verify(!Checkpoint.validate(null, M6.mission))
    }
}
