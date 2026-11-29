import QtQuick
import QtTest
import "../app/scripts/Abilities.js" as Abilities
TestCase {
    name: "TacticalAbilities"
    function unit(type) { return {typeId: type, alive: true, team: "player", abilityCooldown: 0, abilityActive: 0, stats: {speed: 3}, speed: 3, experience: 0} }
    function test_guard_and_focus_expire_and_recharge() {
        const u = unit("orc_warrior"), ctx = {}
        verify(Abilities.cast(u, ctx))
        compare(Abilities.incomingMultiplier(u), 0.5)
        verify(!Abilities.cast(u, ctx))
        Abilities.step(u, 8)
        compare(Abilities.incomingMultiplier(u), 1)
        compare(u.speed, 3)
        verify(!Abilities.cast(u, ctx))
        Abilities.step(u, 10)
        verify(Abilities.cast(u, ctx))
        const archer = unit("orc_archer")
        verify(Abilities.cast(archer, ctx))
        compare(Abilities.damageMultiplier(archer), 1.5)
        Abilities.step(archer, 8)
        compare(Abilities.damageMultiplier(archer), 1)
    }
    function test_repair_cost_range_and_no_overheal() {
        const u = unit("goblin_worker"), b = {hp: 900, maxHp: 1000}
        let iron = 34, nearby = true
        const ctx = {iron: () => iron, spend: n => {iron -= n; return true}, repairTarget: () => nearby && b.hp < b.maxHp ? b : null}
        verify(!Abilities.cast(u, ctx)); compare(b.hp, 900); compare(iron, 34)
        iron = 100; nearby = false
        verify(!Abilities.cast(u, ctx)); compare(iron, 100)
        nearby = true
        verify(Abilities.cast(u, ctx)); compare(b.hp, 1000); compare(iron, 65)
        verify(!Abilities.cast(unit("goblin_worker"), ctx)); compare(iron, 65)
    }
    function test_smash_requires_targets_and_has_building_damage() {
        const u = unit("ironhide_ogre"), enemy = {hp: 100}, gate = {hp: 1200, isBuilding: true}
        let targets = []
        const ctx = {targets: () => targets, damage: (caster, target, amount) => target.hp -= amount}
        verify(!Abilities.cast(u, ctx)); compare(u.abilityCooldown, 0)
        targets = [enemy, gate]
        verify(Abilities.cast(u, ctx)); compare(enemy.hp, 55); compare(gate.hp, 1100)
        verify(!Abilities.cast(u, ctx))
    }
    function test_veterancy_has_three_bounded_ranks() {
        compare(Abilities.rank(0), 0); compare(Abilities.rank(3), 1); compare(Abilities.rank(8), 2); compare(Abilities.rank(999), 2)
        const u = unit("orc_warrior"); u.experience = 8
        fuzzyCompare(Abilities.damageMultiplier(u), 1.2, 0.0001)
    }
}
