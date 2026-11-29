import QtQuick
import QtTest
import "../app/missions/m3_hold.js" as M3
import "../app/scripts/Mission.js" as Mission
import "../app/scripts/Triggers.js" as Triggers
import "../app/scripts/Objectives.js" as Objectives
import "../app/scripts/EnemyAI.js" as EnemyAI
TestCase {
    name: "FoundryVictory"
    function world(difficulty) {
        const m=Mission.load(M3.mission,difficulty || "warrior")
        const w={mission:m,time:0,phase:"playing",units:[],entities:{},lastWave:0,
            objectives:Objectives.create(m.objectives),triggers:Triggers.create(m.triggers),
            ai:EnemyAI.create(Mission.enemyConfig(m),difficulty || "warrior")}
        for(const e of m.entities) if(e.tag) w.entities[e.tag]={alive:true,team:e.team,hp:100,maxHp:100}
        w.query={entityByTag:tag=>w.entities[tag] || null,countUnits:team=>w.units.filter(u=>u.alive&&u.team===team).length}
        w.pump=function(){
            let guard=0
            while(w.objectives.events.length && guard++<20)
                for(const e of Objectives.drain(w.objectives)) Triggers.handle(w.triggers,e,w.ctx)
        }
        w.ctx={query:w.query,objectiveComplete:id=>Objectives.get(w.objectives,id).state==="complete",actions:{
            message:()=>{},showDialogue:()=>{},playAudio:()=>{},
            progressObjective:a=>Objectives.addProgress(w.objectives,a.id,a.delta,a.target,w.time),
            completeObjective:a=>Objectives.complete(w.objectives,a.id,w.time),
            failObjective:a=>Objectives.fail(w.objectives,a.id,w.time),
            addObjective:a=>Objectives.add(w.objectives,a),
            spawnUnits:a=>{for(const def of a.units){const u={tag:def.tag,alive:true,team:a.team,inWave:true};w.units.push(u);if(u.tag)w.entities[u.tag]=u}},
            endMission:a=>{w.phase=a.result}
        }}
        w.destroy=function(tag){const e=w.entities[tag];e.alive=false;e.hp=0;Triggers.handle(w.triggers,{type:"entityDestroyed",tag:tag},w.ctx);w.pump()}
        w.step=function(dt){
            w.time+=dt;Triggers.step(w.triggers,dt,w.ctx)
            if(w.phase!=="playing")return
            Objectives.step(w.objectives,w.query,w.time)
            const completed=EnemyAI.completedWaves(w.ai,w.lastWave,w.units)
            for(const wave of completed){w.lastWave=wave;Triggers.handle(w.triggers,{type:"waveCompleted",wave:wave},w.ctx);w.pump()}
            w.pump()
            if(Objectives.anyPrimaryFailed(w.objectives))w.phase="defeat"
            else if(Objectives.allPrimaryComplete(w.objectives))w.phase="victory"
        }
        return w
    }
    function test_rush_victory_before_any_wave_on_all_difficulties(){
        for(const difficulty of ["story","warrior","warchief"]){
            const w=world(difficulty);w.destroy("enemy_fortress");w.step(.1)
            compare(w.phase,"victory",difficulty);compare(w.ai.wavesLaunched,0)
            verify(!w.entities.assault_leader,"rush victory must not require an unspawned boss")
        }
    }
    function test_destroying_fortress_does_not_ignore_living_enemies(){
        const w=world();w.units.push({alive:true,team:"enemy",inWave:false});w.destroy("enemy_fortress");w.step(.1)
        compare(w.phase,"playing")
        w.units[0].alive=false;w.step(.1);compare(w.phase,"victory")
    }
    function test_clearing_troops_while_fortress_alive_is_not_a_rush_victory(){
        const w=world();w.step(.1);compare(w.phase,"playing")
    }
    function test_protected_building_loss_cannot_become_rush_victory(){
        for(const tag of ["player_foundry","player_fortress"]){
            const w=world();w.destroy("enemy_fortress");w.destroy(tag);w.step(.1);compare(w.phase,"defeat",tag)
        }
    }
    function test_queued_flank_still_counts_as_live_force_if_it_arrives_before_clear(){
        const w=world();w.ai.wavesLaunched=1
        Triggers.handle(w.triggers,{type:"waveLaunched"},w.ctx)
        w.destroy("enemy_fortress");w.step(20)
        verify(w.units.length>0);compare(w.phase,"playing")
        for(const u of w.units)u.alive=false
        w.step(.1);compare(w.phase,"victory")
    }
    function test_overlapping_waves_credit_all_cleared_waves_once(){
        const w=world();w.ai.wavesLaunched=3;w.units.push({alive:true,team:"enemy",inWave:true})
        w.step(.1);compare(Objectives.get(w.objectives,"survive").current,0)
        w.units[0].alive=false;w.step(.1)
        compare(Objectives.get(w.objectives,"survive").current,3)
        w.step(.1);compare(Objectives.get(w.objectives,"survive").current,3)
    }
    function test_defensive_route_still_spawns_leader_and_wins(){
        const w=world();Objectives.complete(w.objectives,"prepare",200);w.ai.wavesLaunched=5;w.step(.1)
        compare(Objectives.get(w.objectives,"survive").state,"complete")
        verify(w.entities.assault_leader.alive);compare(w.phase,"playing")
        w.destroy("assault_leader");w.step(.1)
        compare(w.phase,"victory");verify(w.entities.enemy_fortress.alive)
    }
    function test_invalid_protected_reference_is_rejected(){
        const def=JSON.parse(JSON.stringify(M3.mission));def.triggers[def.triggers.length-1].when.protect=["missing_foundry"]
        verify(Mission.validate(def).some(e=>e.indexOf("protected tag")>=0))
    }
}
