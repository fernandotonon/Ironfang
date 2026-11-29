import QtQuick
import QtQuick3D

import QtQuick.Timeline

Node {
    id: node
    // --- Ironfang runtime API (added by scripts/import-runtime.py) ---
    property string clip: "Idle"
    readonly property var clips: ["Attack", "Death", "Hit", "Idle", "Walk"]
    signal clipFinished(string name)

    // Resources
    Texture {
        id: qtmesh_gen3d_1_1794044196540_diffuse_png_texture
        objectName: "qtmesh_gen3d_1_1794044196540_diffuse.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794044196540_diffuse.png"
    }
    Texture {
        id: qtmesh_gen3d_1_1794044196540_roughness_png_texture
        objectName: "qtmesh_gen3d_1_1794044196540_roughness.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794044196540_roughness.png"
    }
    Texture {
        id: qtmesh_gen3d_1_1794044196540_normal_png_texture
        objectName: "qtmesh_gen3d_1_1794044196540_normal.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794044196540_normal.png"
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1794044196540_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1794044196540_mesh_mat"
        baseColorMap: qtmesh_gen3d_1_1794044196540_diffuse_png_texture
        metalnessMap: qtmesh_gen3d_1_1794044196540_roughness_png_texture
        roughnessMap: qtmesh_gen3d_1_1794044196540_roughness_png_texture
        roughness: 1
        normalMap: qtmesh_gen3d_1_1794044196540_normal_png_texture
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin
        joints: [
            hips,
            spine,
            spine1,
            spine2,
            leftShoulder,
            leftArm,
            rightShoulder,
            rightArm,
            leftForeArm,
            rightForeArm,
            leftHand,
            rightHand,
            leftUpLeg,
            rightUpLeg,
            joint_10,
            joint_13,
            joint_19,
            joint_26,
            joint_29,
            leftLeg,
            rightLeg,
            neck,
            joint_11,
            joint_14,
            joint_16,
            joint_20,
            joint_27,
            joint_30,
            joint_32,
            joint_35,
            leftFoot,
            rightFoot,
            head,
            joint_12,
            joint_15,
            joint_17,
            joint_21,
            joint_28,
            joint_31,
            joint_33,
            joint_36,
            joint_41,
            joint_45
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00171086, 0, 1, 0, 0.00439342, 0, 0, 1, -0.0103045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00171086, 0, 1, 0, -0.0583117, 0, 0, 1, -0.0103045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00171086, 0, 1, 0, -0.132774, 0, 0, 1, -0.00638546, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00171086, 0, 1, 0, -0.215074, 0, 0, 1, 0.00537175, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0526588, 0, 1, 0, -0.285618, 0, 0, 1, 0.0132099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.154555, 0, 1, 0, -0.238589, 0, 0, 1, 0.0132099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.049237, 0, 1, 0, -0.285618, 0, 0, 1, 0.0132099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.151133, 0, 1, 0, -0.238589, 0, 0, 1, 0.0132099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.252531, 0, 1, 0, -0.19156, 0, 0, 1, 0.0328052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.24911, 0, 1, 0, -0.19156, 0, 0, 1, 0.0328052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.401456, 0, 1, 0, -0.183722, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.398034, 0, 1, 0, -0.183722, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0918495, 0, 1, 0, 0.035746, 0, 0, 1, -0.0103045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0884277, 0, 1, 0, 0.035746, 0, 0, 1, -0.0103045, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.421051, 0, 1, 0, -0.160207, 0, 0, 1, 0.021048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452404, 0, 1, 0, -0.168046, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456323, 0, 1, 0, -0.215074, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.41763, 0, 1, 0, -0.160207, 0, 0, 1, 0.021048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.452901, 0, 1, 0, -0.171965, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123202, 0, 1, 0, 0.216023, 0, 0, 1, -0.00246639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.11978, 0, 1, 0, 0.216023, 0, 0, 1, 0.00145268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00171086, 0, 1, 0, -0.305213, 0, 0, 1, 0.00929082, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436728, 0, 1, 0, -0.140612, 0, 0, 1, 0.021048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.475918, 0, 1, 0, -0.168046, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456323, 0, 1, 0, -0.195479, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.471999, 0, 1, 0, -0.215074, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.433306, 0, 1, 0, -0.140612, 0, 0, 1, 0.021048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.472497, 0, 1, 0, -0.168046, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.45682, 0, 1, 0, -0.199398, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.452901, 0, 1, 0, -0.218994, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.134959, 0, 1, 0, 0.35711, 0, 0, 1, 0.0132099, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.131537, 0, 1, 0, 0.35711, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00171086, 0, 1, 0, -0.332647, 0, 0, 1, 0.00145268, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460242, 0, 1, 0, -0.128855, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495514, 0, 1, 0, -0.164127, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.475918, 0, 1, 0, -0.195479, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.487675, 0, 1, 0, -0.215074, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.45682, 0, 1, 0, -0.128855, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.492092, 0, 1, 0, -0.164127, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.472497, 0, 1, 0, -0.199398, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464658, 0, 1, 0, -0.218994, 0, 0, 1, 0.017129, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170231, 0, 1, 0, 0.423734, 0, 0, 1, -0.0690906, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.166809, 0, 1, 0, 0.423734, 0, 0, 1, -0.0690906, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: a4
        objectName: "a4"
        Node {
            id: mesh_plusz
            objectName: "mesh_plusz"
            Node {
                id: hips
                objectName: "Hips"
                position: Qt.vector3d(0.00171086, -0.00439342, 0.0103045)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0627051, 0)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0744623, -0.00391907)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0823005, -0.0117572)
                            Node {
                                id: neck
                                objectName: "Neck"
                                position: Qt.vector3d(0, 0.0901386, -0.00391907)
                                Node {
                                    id: head
                                    objectName: "Head"
                                    position: Qt.vector3d(0, 0.0274335, 0.00783814)
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(0.0509479, 0.0705432, -0.00783814)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(0.101896, -0.0470288, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(0.0979767, -0.0470288, -0.0195953)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(0.148925, -0.00783814, 0.0156763)
                                            Node {
                                                id: joint_10
                                                objectName: "joint_10"
                                                position: Qt.vector3d(0.0195954, -0.0235144, -0.00391907)
                                                Node {
                                                    id: joint_11
                                                    objectName: "joint_11"
                                                    position: Qt.vector3d(0.0156763, -0.0195954, 0)
                                                    Node {
                                                        id: joint_12
                                                        objectName: "joint_12"
                                                        position: Qt.vector3d(0.0235144, -0.0117572, 0.00391907)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_13
                                                objectName: "joint_13"
                                                position: Qt.vector3d(0.0509479, -0.0156763, 0)
                                                Node {
                                                    id: joint_14
                                                    objectName: "joint_14"
                                                    position: Qt.vector3d(0.0235144, 0, 0)
                                                    Node {
                                                        id: joint_15
                                                        objectName: "joint_15"
                                                        position: Qt.vector3d(0.0195954, -0.00391906, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_16
                                                objectName: "joint_16"
                                                position: Qt.vector3d(0.054867, 0.0117572, 0)
                                                Node {
                                                    id: joint_17
                                                    objectName: "joint_17"
                                                    position: Qt.vector3d(0.0195954, 0, 0)
                                                    Node {
                                                        id: joint_18
                                                        objectName: "joint_18"
                                                        position: Qt.vector3d(0.0156763, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(0.054867, 0.0313526, 0)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(0.0156763, 0, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(0.0156763, 0, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                            Node {
                                id: rightShoulder
                                objectName: "RightShoulder"
                                position: Qt.vector3d(-0.0509479, 0.0705432, -0.00783814)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(-0.101896, -0.0470288, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(-0.0979767, -0.0470288, -0.0195953)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(-0.148925, -0.00783814, 0.0156763)
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(-0.0195954, -0.0235144, -0.00391907)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(-0.0156763, -0.0195954, 0)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(-0.0235144, -0.0117572, 0.00391907)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_29
                                                objectName: "joint_29"
                                                position: Qt.vector3d(-0.054867, -0.0117572, 0)
                                                Node {
                                                    id: joint_30
                                                    objectName: "joint_30"
                                                    position: Qt.vector3d(-0.0195954, -0.00391908, 0)
                                                    Node {
                                                        id: joint_31
                                                        objectName: "joint_31"
                                                        position: Qt.vector3d(-0.0195954, -0.00391906, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_32
                                                objectName: "joint_32"
                                                position: Qt.vector3d(-0.058786, 0.0156763, 0)
                                                Node {
                                                    id: joint_33
                                                    objectName: "joint_33"
                                                    position: Qt.vector3d(-0.0156763, 0, 0)
                                                    Node {
                                                        id: joint_34
                                                        objectName: "joint_34"
                                                        position: Qt.vector3d(-0.0156763, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_35
                                                objectName: "joint_35"
                                                position: Qt.vector3d(-0.054867, 0.0352716, 0)
                                                Node {
                                                    id: joint_36
                                                    objectName: "joint_36"
                                                    position: Qt.vector3d(-0.0117572, 0, 0)
                                                    Node {
                                                        id: joint_37
                                                        objectName: "joint_37"
                                                        position: Qt.vector3d(-0.0156763, 0, 0)
                                                    }
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
                Node {
                    id: leftUpLeg
                    objectName: "LeftUpLeg"
                    position: Qt.vector3d(0.0901386, -0.0313526, 0)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(0.0313526, -0.180277, -0.00783814)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(0.0117572, -0.141086, -0.0156763)
                            Node {
                                id: joint_41
                                objectName: "joint_41"
                                position: Qt.vector3d(0.0352716, -0.0666242, 0.0823005)
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(-0.0901386, -0.0313526, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(-0.0313525, -0.180277, -0.0117572)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(-0.0117572, -0.141086, -0.0156763)
                            Node {
                                id: joint_45
                                objectName: "joint_45"
                                position: Qt.vector3d(-0.0352716, -0.0666242, 0.0862195)
                            }
                        }
                    }
                }
            }
        }
        Model {
            id: a4_mesh
            objectName: "a4_mesh"
            source: "meshes/meshes_0__mesh.mesh"
            pickable: true
            skin: skin
            materials: [
                qtmesh_gen3d_1_1794044196540_mesh_mat_material
            ]
        }
    }

    // Animations:
    Timeline {
        id: attack_timeline
        objectName: "Attack"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1967
        currentFrame: 0
        enabled: node.clip === "Attack"
        animations: TimelineAnimation {
            duration: 1967
            from: 0
            to: 1967
            running: node.clip === "Attack"
            loops: 1
            // deferred: the handler usually switches `clip`, which drives `running`
            onFinished: Qt.callLater(function() { if (node) node.clipFinished("Attack") })
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_0.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
    }
    Timeline {
        id: death_timeline
        objectName: "Death"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1967
        currentFrame: 0
        enabled: node.clip === "Death"
        animations: TimelineAnimation {
            duration: 1967
            from: 0
            to: 1967
            running: node.clip === "Death"
            loops: 1
            // deferred: the handler usually switches `clip`, which drives `running`
            onFinished: Qt.callLater(function() { if (node) node.clipFinished("Death") })
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_1.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
    }
    Timeline {
        id: hit_timeline
        objectName: "Hit"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1467
        currentFrame: 0
        enabled: node.clip === "Hit"
        animations: TimelineAnimation {
            duration: 1467
            from: 0
            to: 1467
            running: node.clip === "Hit"
            loops: 1
            // deferred: the handler usually switches `clip`, which drives `running`
            onFinished: Qt.callLater(function() { if (node) node.clipFinished("Hit") })
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_2.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
    }
    Timeline {
        id: idle_timeline
        objectName: "Idle"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1967
        currentFrame: 0
        enabled: node.clip === "Idle"
        animations: TimelineAnimation {
            duration: 1967
            from: 0
            to: 1967
            running: node.clip === "Idle"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_3.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
    }
    Timeline {
        id: walk_timeline
        objectName: "Walk"
        property real framesPerSecond: 1000
        startFrame: 0
        endFrame: 1967
        currentFrame: 0
        enabled: node.clip === "Walk"
        animations: TimelineAnimation {
            duration: 1967
            from: 0
            to: 1967
            running: node.clip === "Walk"
            loops: Animation.Infinite
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_4.qad"
        }
        KeyframeGroup {
            target: hips
            property: "position"
            keyframeSource: "animations/hips_position_4.qad"
        }
        KeyframeGroup {
            target: hips
            property: "rotation"
            keyframeSource: "animations/hips_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_4.qad"
        }
    }
}
