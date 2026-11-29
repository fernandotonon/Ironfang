// The 3D scene: view, camera rig, lights, ground, and the roots that entities are parented to.
import QtQuick
import QtQuick3D
import QtQuick3D.Helpers
import Clayground.Canvas3D
import "scripts/Environment.js" as Environment

View3D {
    id: view3d
    property string assetBase: ""
    property string missionId: ""
    readonly property string terrainPath: "assets/runtime/environment/" + (["m1_embers", "m2_stolen_mine", "m3_hold", "m4_ashlands", "m5_hammerfall", "m6_traitors_gate", "m7_broken_crown"].indexOf(missionId) >= 0 ? missionId + ".jpg" : "m2_stolen_mine.jpg")
    property real cameraSpeed: 1
    property real simulationTime: 0
    property var hazards: []
    property bool debugGrid: false
    property real mapSizeX: 64
    property real mapSizeZ: 64
    readonly property alias rig: rig
    readonly property alias unitRoot: unitRoot
    readonly property alias buildingRoot: buildingRoot
    readonly property alias projectileRoot: projectileRoot
    readonly property alias moveMarker: moveMarker

    camera: rig.camera
    environment: SceneEnvironment {
        clearColor: "#302c29"
        backgroundMode: SceneEnvironment.Color
        antialiasingMode: SceneEnvironment.MSAA
        antialiasingQuality: SceneEnvironment.Medium
    }

    RtsCamera { id: rig; keyPanSpeed: 0.9 * view3d.cameraSpeed; mapSizeX: view3d.mapSizeX; mapSizeZ: view3d.mapSizeZ }

    DirectionalLight {
        eulerRotation.x: -58; eulerRotation.y: -32
        brightness: 1.25; color: "#ffe1ac"
        ambientColor: "#514a40"
    }
    DirectionalLight { eulerRotation.x: -25; eulerRotation.y: 145; brightness: 0.4; color: "#c9d6ff" }

    // ground
    Model {
        source: "#Rectangle"
        eulerRotation.x: -90
        position: Qt.vector3d(view3d.mapSizeX / 2, 0, view3d.mapSizeZ / 2)
        scale: Qt.vector3d(view3d.mapSizeX / 100, view3d.mapSizeZ / 100, 1)
        materials: PrincipledMaterial {
            baseColor: "#c6bba6"; roughness: 0.98; metalness: 0
            baseColorMap: Texture {
                source: view3d.assetBase ? view3d.assetBase + view3d.terrainPath : Qt.resolvedUrl(view3d.terrainPath)
                scaleU: 1; scaleV: 1
            }
        }
        pickable: false
    }
    // subtle 8 m grid
    Repeater3D {
        model: view3d.debugGrid ? Math.floor(view3d.mapSizeX / 8) + 1 : 0
        Model {
            source: "#Cube"
            position: Qt.vector3d(index * 8, 0.01, view3d.mapSizeZ / 2)
            scale: Qt.vector3d(0.0003, 0.0002, view3d.mapSizeZ / 100)
            materials: PrincipledMaterial { baseColor: "#565a53"; lighting: PrincipledMaterial.NoLighting }
            pickable: false
        }
    }
    Repeater3D {
        model: view3d.debugGrid ? Math.floor(view3d.mapSizeZ / 8) + 1 : 0
        Model {
            source: "#Cube"
            position: Qt.vector3d(view3d.mapSizeX / 2, 0.01, index * 8)
            scale: Qt.vector3d(view3d.mapSizeX / 100, 0.0002, 0.0003)
            materials: PrincipledMaterial { baseColor: "#565a53"; lighting: PrincipledMaterial.NoLighting }
            pickable: false
        }
    }

    // Deterministic decorative scree. Never participates in picking or navigation.
    Repeater3D {
        model: 64
        Model {
            required property int index
            readonly property real seed: index * 2.399963
            source: "#Sphere"
            position: Qt.vector3d(((index * 37 + 11) % 101) / 101 * view3d.mapSizeX, -0.035, ((index * 61 + 7) % 103) / 103 * view3d.mapSizeZ)
            scale: Qt.vector3d(0.004 + (index % 3) * 0.002, 0.0007, 0.003 + (index % 4) * 0.001)
            eulerRotation.y: seed * 57
            materials: PrincipledMaterial { baseColor: index % 3 === 0 ? "#554534" : "#383831"; roughness: 1 }
            pickable: false
        }
    }
    // Reuse actual rock meshes at the map perimeter. Decorative, outside navigation.
    Repeater3D {
        model: 24
        Node {
            required property int index
            readonly property int side: Math.floor(index / 6)
            readonly property real along: (index % 6 + 0.5) / 6
            position: Qt.vector3d(side < 2 ? (side === 0 ? -4 : view3d.mapSizeX + 4) : along * view3d.mapSizeX,
                                 1.36, side >= 2 ? (side === 2 ? -4 : view3d.mapSizeZ + 4) : along * view3d.mapSizeZ)
            eulerRotation.y: index * 47
            Loader3D {
                source: view3d.assetBase ? view3d.assetBase + "assets/runtime/large_rocks/LargeRocks.qml" : Qt.resolvedUrl("assets/runtime/large_rocks/LargeRocks.qml")
                scale: Qt.vector3d(12, 7, 12)
            }
        }
    }

    Repeater3D {
        model: view3d.hazards
        Model {
            required property var modelData
            id: hazardMarker
            readonly property string phase: Environment.phase(modelData, view3d.simulationTime)
            visible: phase !== "cool"
            source: "#Cylinder"
            position: Qt.vector3d(modelData.x, 0.04, modelData.z)
            scale: Qt.vector3d(modelData.radius * 0.02, 0.0005, modelData.radius * 0.02)
            materials: PrincipledMaterial { baseColor: hazardMarker.phase === "active" ? "#ed743b" : "#e5c570"; opacity: 0.35; alphaMode: PrincipledMaterial.Blend; lighting: PrincipledMaterial.NoLighting }
            pickable: false
        }
    }

    Node { id: buildingRoot }
    Node { id: unitRoot }
    Node { id: projectileRoot }

    // order marker: flat ring that grows and fades
    Node {
        id: moveMarker
        visible: false
        property color tone: "#e0b24a"
        function showAt(x, z, c) { position = Qt.vector3d(x, 0.02, z); tone = c; visible = true; markerAnim.restart() }
        Model {
            id: markerModel
            source: "#Cylinder"
            scale: Qt.vector3d(0.014, 0.0006, 0.014)
            materials: PrincipledMaterial { baseColor: moveMarker.tone; lighting: PrincipledMaterial.NoLighting }
            pickable: false
        }
        SequentialAnimation {
            id: markerAnim
            ParallelAnimation {
                NumberAnimation { target: markerModel; property: "scale.x"; from: 0.004; to: 0.016; duration: 250 }
                NumberAnimation { target: markerModel; property: "scale.z"; from: 0.004; to: 0.016; duration: 250 }
            }
            PauseAnimation { duration: 350 }
            ScriptAction { script: moveMarker.visible = false }
        }
    }
}
