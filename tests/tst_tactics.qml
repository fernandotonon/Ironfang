import QtQuick
import QtTest
import "../app" as Game
import "../app/scripts/Tactics.js" as Tactics
import "../app/scripts/Combat.js" as Combat
import "../app/scripts/EnemyAI.js" as EnemyAI
import "../app/config/balance.js" as Balance
TestCase {
    name: "ResponsiveTactics"
    Component { id: actualUnit; Game.UnitView { useModel: false } }
    function test_actual_unit_arrival_enables_engagement() {
        const u=actualUnit.createObject(null,{typeId:"orc_warrior",team:"player",stats:Balance.units.orc_warrior})
        verify(u!==null)
        try {
            u.order="move";u.moveAlong([{x:1,z:0}]);u.arrive()
            compare(u.order,"idle");compare(u.path.length,0)
            let hits=0
            Tactics.step(u,.1,true,[soldier("enemy",1,0)],()=>hits++)
            compare(hits,1);compare(u.order,"attack")
        } finally { u.destroy() }
    }
    function soldier(team, x, z) {
        return {entityId: 1, typeId: "orc_warrior", team: team, x: x, z: z, radius: .55, isUnit:true, isBuilding:false,
            alive:true, hp:110, maxHp:110, stats:Balance.units.orc_warrior, cooldown:0, order:"idle", path:[], target:null,
            autoAcquired:false, returning:false, chaseOrigin:null, guardOrigin:null, escortTarget:null, primaryTarget:null,
            orderPoint:null, repathTimer:0, blockedFor:0, patrolTimer:0, patrolIndex:0, inWave:false, moves:0,
            moveTo:function(p) {this.path=[p];this.lastMove=p;this.moves++}, stop:function(){this.path=[]},
            lookAt:function(t){}, play:function(clip){}}
    }
    function test_finished_move_reacts_to_adjacent_enemy() {
        const u=soldier("player",0,0), enemy=soldier("enemy",1,0)
        u.order="move";u.orderPoint={x:0,z:0}
        let hits=0
        Tactics.step(u,.1,true,[enemy],()=>hits++)
        compare(u.order,"attack");compare(u.target,enemy);compare(hits,1)
        compare(u.orderPoint,null)
    }
    function test_retreat_can_strike_at_contact_without_abandoning_destination() {
        const u=soldier("player",0,0), enemy=soldier("enemy",1,0)
        u.order="move";u.path=[{x:10,z:0}]
        let hits=0
        Tactics.step(u,.1,true,[enemy],()=>hits++)
        compare(hits,1);compare(u.order,"move");compare(u.path[0].x,10);compare(u.moves,0)
        enemy.x=12
        Tactics.step(u,.1,false,[enemy],()=>hits++)
        compare(u.target,null);compare(u.path[0].x,10)
    }
    function test_attack_move_kills_interceptor_then_resumes_route() {
        const u=soldier("player",0,0), enemy=soldier("enemy",1,0)
        u.order="attackMove";u.orderPoint={x:12,z:0};enemy.hp=1
        Tactics.step(u,.1,true,[enemy],(a,t)=>Combat.applyDamage(t,14))
        verify(!enemy.alive)
        Tactics.step(u,.1,false,[enemy],()=>fail("dead target attacked"))
        compare(u.target,null);compare(u.order,"attackMove");compare(u.lastMove.x,12)
        u.x=12;u.path=[]
        Tactics.step(u,.1,false,[],()=>{})
        compare(u.order,"idle")
    }
    function test_explicit_focus_fire_is_not_overridden() {
        const u=soldier("player",0,0), target=soldier("enemy",6,0), distraction=soldier("enemy",1,0)
        u.order="attack";u.target=target
        Tactics.step(u,.1,true,[distraction,target],()=>{})
        compare(u.target,target)
    }
    function test_friendly_conversion_cancels_attack() {
        const u=soldier("player",0,0), target=soldier("player",1,0)
        u.order="attack";u.target=target
        Tactics.step(u,.1,false,[target],()=>fail("friendly fire"))
        compare(u.target,null);compare(u.order,"idle")
        verify(!Combat.isHostile({team:"neutral"},{team:"player"}))
    }
    function test_allies_help_but_workers_and_explicit_orders_stay_under_control() {
        const victim=soldier("player",0,0), attacker=soldier("enemy",8,0)
        const helper=soldier("player",3,0), mover=soldier("player",3,0), worker=soldier("player",3,0), focused=soldier("player",3,0)
        mover.order="move"; worker.typeId="goblin_worker";focused.order="attack";focused.target=soldier("enemy",4,0)
        Tactics.alert(victim,attacker,[helper,mover,worker,focused])
        compare(helper.target,attacker);compare(mover.target,null);compare(worker.target,null)
        verify(focused.target!==attacker)
    }
    function test_guard_helps_nearby_worker_against_more_distant_archer() {
        const helper=soldier("player",0,0), worker=soldier("player",10,0), archer=soldier("enemy",17,0)
        worker.typeId="goblin_worker";archer.typeId="orc_archer";archer.stats=Balance.units.orc_archer
        verify(Combat.inRange(archer,archer.stats,worker))
        Tactics.alert(worker,archer,[helper])
        compare(helper.target,archer);compare(helper.order,"attack")
    }
    function test_escort_does_not_leave_charge_for_distant_fight() {
        const u=soldier("player",0,0), charge=soldier("player",20,0), enemy=soldier("enemy",1,0)
        u.order="escort";u.escortTarget=charge;u.target=enemy;u.autoAcquired=true
        Tactics.step(u,.1,true,[enemy],()=>fail("escort chased away"))
        compare(u.target,null);compare(u.order,"escort");verify(u.lastMove.x>15)
        charge.alive=false
        Tactics.step(u,.1,false,[],()=>{})
        compare(u.escortTarget,null);compare(u.order,"idle")
    }
    function test_escort_reacts_to_attack_and_then_follows_moving_charge() {
        const u=soldier("player",0,0), charge=soldier("player",3,0), enemy=soldier("enemy",1,0)
        u.order="escort";u.escortTarget=charge;enemy.hp=1
        Tactics.step(u,.1,true,[enemy],(a,t)=>Combat.applyDamage(t,14))
        charge.x=9
        Tactics.step(u,.1,false,[],()=>{})
        compare(u.order,"escort");verify(u.lastMove.x>5)
    }
    function test_guards_return_home_without_immediately_reacquiring_leashed_target() {
        const u=soldier("enemy",20,0), enemy=soldier("player",21,0)
        u.order="attack";u.target=enemy;u.autoAcquired=true;u.guardOrigin={x:0,z:0};u.chaseOrigin={x:0,z:0}
        Tactics.step(u,.1,true,[enemy],()=>{})
        verify(u.returning);compare(u.lastMove.x,0);compare(u.target,null)
        Tactics.step(u,.1,true,[enemy],()=>fail("leash ignored"))
        compare(u.target,null)
    }
    function test_guard_patrols_only_walkable_local_points() {
        const u=soldier("enemy",5,5);u.guardOrigin={x:5,z:5}
        Tactics.step(u,.1,true,[],()=>{},()=>false)
        compare(u.moves,0)
        u.patrolTimer=0
        Tactics.step(u,.1,true,[],()=>{},()=>true)
        compare(u.moves,1);verify(Combat.dist(u.guardOrigin,u.lastMove)<=2)
    }
    function test_unreachable_target_retries_at_interval_not_every_tick() {
        const u=soldier("player",0,0), enemy=soldier("enemy",5,0)
        u.moveTo=function(p){this.moves++};u.order="attack";u.target=enemy;u.autoAcquired=true;u.chaseOrigin={x:0,z:0}
        for(let i=0;i<20;i++) Tactics.step(u,.05,false,[],()=>{})
        verify(u.moves<=3,"pathfinding retried every tick: "+u.moves)
    }
    function test_authored_wave_values_and_difficulty_both_apply() {
        const cfg=Object.assign({},Balance.enemy,{waveInterval:120,waveGrowth:2})
        compare(EnemyAI.create(cfg,"warrior").waveInterval,120)
        compare(EnemyAI.create(cfg,"warrior").waveGrowth,2)
        compare(EnemyAI.create(cfg,"story").waveGrowth,1)
        verify(EnemyAI.create(cfg,"warchief").waveInterval<120)
    }
    function test_busy_producer_does_not_skip_rotation_or_lose_bonus_ogre() {
        const cfg=Object.assign({},Balance.enemy,{startIron:1000})
        const ai=EnemyAI.create(cfg,"warrior");ai.wavesLaunched=2
        let busy=true,time=0;const made=[]
        const world={get time(){return time},enemyUnits:[],playerFortress:null,canProduce:()=>!busy,produce:t=>made.push(t),launchWave:()=>{}}
        for(time=0;time<10;time++) EnemyAI.step(ai,1,cfg,world)
        compare(ai.productionIndex,0);verify(!ai.ogreQueuedForWave)
        busy=false;time=11;EnemyAI.step(ai,1,cfg,world)
        compare(made[0],"ironhide_ogre");compare(ai.ogreQueuedForWave,3)
        time=12;EnemyAI.step(ai,1,cfg,world)
        compare(made[1],"orc_warrior");compare(ai.productionIndex,1)
    }
}
