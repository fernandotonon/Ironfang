import QtQuick
import QtTest
import "../app" as Game
TestCase {
    name: "CameraSafety"
    Game.RtsCamera { id: rig; smoothMs: 0 }
    function init() { rig.applyState({px: 30, py: 0, pz: 30, yaw: 0, pitch: 52, distance: 30}) }
    function test_accidental_zoom_out_stops_and_does_not_drift() {
        for (let i = 0; i < 80; ++i) rig.zoomToward(Qt.vector3d(45, 0, 45), 1.2)
        compare(rig.goalDistance, 44)
        const p = rig.goalPivot
        rig.zoomToward(Qt.vector3d(50, 0, 50), 1.2)
        compare(rig.goalPivot, p)
    }
    function test_close_zoom_and_mission_pose_are_clamped() {
        rig.applyState({distance: 95, pitch: 15})
        compare(rig.goalDistance, 44)
        compare(rig.goalPitch, 38)
        for (let i = 0; i < 80; ++i) rig.zoomBy(0.8)
        compare(rig.goalDistance, 16)
        verify(rig.goalPosition.y >= rig.minHeight)
    }
}
