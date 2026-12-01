import QtQuick
import QtTest
import "../app/config/balance.js" as Balance
import "../app/scripts/Clan.js" as Clan
import "../app/scripts/Campaign.js" as Campaign
import "../app/scripts/Save.js" as Save
import "../app/scripts/Economy.js" as Economy

TestCase {
    name: "ClanProgression"

    function test_first_clear_and_legacy_save() {
        let progress = Save.emptyProgress()
        const first = "m1_embers"
        verify(Campaign.isUnlocked(progress, first))
        compare(Clan.available(progress.campaign), 0)
        verify(!Campaign.recordResult(progress, first, "story", {victory: false}).firstClear)
        verify(Campaign.recordResult(progress, first, "story", {victory: true}).firstClear)
        verify(!Campaign.recordResult(progress, first, "warrior", {victory: true}).firstClear)
        verify(!Campaign.recordResult(progress, "classic_siege", "story", {victory: true}).firstClear)
        compare(Clan.available(progress.campaign), 100)
        verify(Clan.buy(progress.campaign, "deep_pockets"))
        verify(!Clan.buy(progress.campaign, "deep_pockets"))
        progress = Save.parse(Save.serialize(progress), "progress").data
        compare(Clan.build(progress.campaign), ["deep_pockets"])
        compare(Clan.available(progress.campaign), 0)
        progress = Save.parse('{"version":1,"campaign":{"completed":{"m1_embers":true}}}', "progress").data
        compare(Clan.available(progress.campaign), 100)
    }

    function test_either_specialization_and_final_budget() {
        for (const branch of Balance.clan.branches) {
            for (const special of branch.slice(1, 3)) {
                const campaign = Save.emptyProgress().campaign
                for (const m of Campaign.missions()) campaign.completed[m.id] = true
                verify(Clan.buy(campaign, branch[0]))
                verify(!Clan.buy(campaign, branch[3]))
                verify(Clan.buy(campaign, special))
                verify(Clan.buy(campaign, branch[3]))
                verify(Clan.buy(campaign, branch[1] === special ? branch[2] : branch[1]))
                const other = Balance.clan.branches.find(b => b !== branch)
                verify(Clan.buy(campaign, other[0]))
                verify(Clan.buy(campaign, other[1]))
                delete campaign.completed.m7_broken_crown
                compare(Clan.available(campaign), 0)
                verify(!Clan.buy(campaign, other[2]))
                campaign.completed.m7_broken_crown = true
                verify(Clan.buy(campaign, other[3]))
                verify(!Clan.buy(campaign, other[2]))
                campaign.upgrades = []
                compare(Clan.available(campaign), 700)
            }
        }
    }

    function test_facing_stance_and_capacity() {
        compare(Clan.carry(10), 12.5)
        compare(Clan.carry(1), 1.25)
        const warrior = {team: "player", typeId: "orc_warrior", x: 7, z: 4, heading: 90, clanStill: 0}
        const front = {x: 8, z: 4}, rear = {x: 6, z: 4}
        const build = ["iron_shields", "hold_the_line"]
        fuzzyCompare(Clan.frontlineDamage(warrior, front, build), 0.85, 0.0001)
        compare(Clan.frontlineDamage(warrior, rear, build), 1)
        warrior.clanStill = 2
        fuzzyCompare(Clan.frontlineDamage(warrior, front, build), 0.7225, 0.0001)
        fuzzyCompare(Clan.frontlineDamage(warrior, rear, build), 0.85, 0.0001)
        compare(Clan.frontlineDamage(warrior, null, build), 1)
    }

    function test_scrap_cannot_be_taken_twice() {
        const pile = {iron: 1}
        compare(Economy.takeFromNode(pile, 13), 1)
        compare(Economy.takeFromNode(pile, 13), 0)
    }
}
