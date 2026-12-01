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
    property url textureData: "maps/textureData.png"
    property url textureData72: "maps/textureData72.png"
    property url textureData74: "maps/textureData74.png"
    Texture {
        id: _0_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData
    }
    Texture {
        id: _1_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData72
    }
    Texture {
        id: _2_texture
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: node.textureData74
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1795995867356_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1795995867356_mesh_mat"
        baseColorMap: _0_texture
        metalnessMap: _1_texture
        roughnessMap: _1_texture
        metalness: 1
        roughness: 1
        normalMap: _2_texture
        alphaMode: PrincipledMaterial.Opaque
    }
    Skin {
        id: skin
        joints: [
            hips,
            spine,
            spine1,
            spine2,
            spine3,
            neck,
            leftShoulder,
            leftArm,
            leftForeArm,
            leftHand,
            joint_11,
            joint_12,
            joint_15,
            joint_16,
            joint_17,
            joint_23,
            joint_24,
            joint_26,
            joint_27,
            joint_28,
            rightShoulder,
            rightArm,
            rightForeArm,
            rightHand,
            joint_34,
            joint_35,
            joint_36,
            joint_38,
            joint_39,
            joint_40,
            joint_42,
            leftUpLeg,
            leftLeg,
            leftFoot,
            joint_56,
            rightUpLeg,
            rightLeg,
            rightFoot,
            joint_61,
            head,
            joint_13,
            joint_18,
            joint_25,
            joint_29,
            joint_37,
            joint_41,
            joint_43,
            joint_46,
            joint_49,
            joint_51,
            joint_57,
            joint_62
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, 0.0538558, 0, 0, 1, -0.00418158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, -0.0127312, 0, 0, 1, -0.00809846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, -0.0910689, 0, 0, 1, -0.0159322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, -0.185074, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, -0.282996, 0, 0, 1, -0.0315998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, -0.326082, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0411146, 0, 1, 0, -0.267329, 0, 0, 1, -0.0315998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.123369, 0, 1, 0, -0.23991, 0, 0, 1, -0.0315998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.236959, 0, 1, 0, -0.196825, 0, 0, 1, -0.0394335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.393634, 0, 1, 0, -0.181157, 0, 0, 1, -0.0159322, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413218, 0, 1, 0, -0.161573, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.432803, 0, 1, 0, -0.145905, 0, 0, 1, -0.00418158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.452387, 0, 1, 0, -0.169407, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.471972, 0, 1, 0, -0.16549, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.491556, 0, 1, 0, -0.161573, 0, 0, 1, -0.00809846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.456304, 0, 1, 0, -0.192908, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.471972, 0, 1, 0, -0.188991, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.44847, 0, 1, 0, -0.200742, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.464138, 0, 1, 0, -0.200742, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.475889, 0, 1, 0, -0.200742, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0450568, 0, 1, 0, -0.267329, 0, 0, 1, -0.0315998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.127311, 0, 1, 0, -0.23991, 0, 0, 1, -0.0315998, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.240901, 0, 1, 0, -0.196825, 0, 0, 1, -0.0394335, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.397576, 0, 1, 0, -0.181157, 0, 0, 1, -0.0198491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.417161, 0, 1, 0, -0.161573, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.436745, 0, 1, 0, -0.145905, 0, 0, 1, -0.00418158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456329, 0, 1, 0, -0.134155, 0, 0, 1, -0.000264694, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456329, 0, 1, 0, -0.169407, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.475914, 0, 1, 0, -0.16549, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.495498, 0, 1, 0, -0.161573, 0, 0, 1, -0.00809846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460246, 0, 1, 0, -0.181157, 0, 0, 1, -0.0198491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0646159, 0, 1, 0, 0.0851908, 0, 0, 1, -0.00418158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.119452, 0, 1, 0, 0.277118, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.142954, 0, 1, 0, 0.433793, 0, 0, 1, -0.00809846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.170372, 0, 1, 0, 0.492547, 0, 0, 1, 0.0741561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0685581, 0, 1, 0, 0.0851908, 0, 0, 1, -0.00418158, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123394, 0, 1, 0, 0.277118, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.146896, 0, 1, 0, 0.433793, 0, 0, 1, -0.0120153, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.174314, 0, 1, 0, 0.492547, 0, 0, 1, 0.0741561, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00197111, 0, 1, 0, -0.474923, 0, 0, 1, 0.0232366, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.452387, 0, 1, 0, -0.134155, 0, 0, 1, 0.00365219, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.49939, 0, 1, 0, -0.157656, 0, 0, 1, -0.00809846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.487639, 0, 1, 0, -0.188991, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.487639, 0, 1, 0, -0.200742, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.46808, 0, 1, 0, -0.130238, 0, 0, 1, 0.00756907, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.499415, 0, 1, 0, -0.157656, 0, 0, 1, -0.00809846, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.479831, 0, 1, 0, -0.17724, 0, 0, 1, -0.0198491, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460246, 0, 1, 0, -0.192908, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452413, 0, 1, 0, -0.200742, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.479831, 0, 1, 0, -0.200742, 0, 0, 1, -0.023766, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.174289, 0, 1, 0, 0.496464, 0, 0, 1, 0.109408, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.178231, 0, 1, 0, 0.496464, 0, 0, 1, 0.109408, 0, 0, 0, 1)
        ]
    }

    // Nodes:
    Node {
        id: node2_rig
        objectName: "2_rig"
        Node {
            id: node1_model
            objectName: "1_model"
            Node {
                id: hips
                objectName: "Hips"
                position: Qt.vector3d(0.00197111, -0.0538558, 0.00418158)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.066587, 0.00391688)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0783377, 0.00783376)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0940052, 0.00783377)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0979221, 0.00783377)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0430857, -0.00783377)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.148842, -0.0470026)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(-0.0430857, 0.0822545, 0.00783377)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(-0.0822545, -0.0274182, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(-0.11359, -0.0430857, 0.00783376)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(-0.156675, -0.0156675, -0.0235013)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(-0.0195844, -0.0195844, -0.00391688)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(-0.0195844, -0.0156675, -0.00783376)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(-0.0195844, -0.0117507, -0.00783377)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(-0.0117507, -0.00391687, -0.00391688)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(-0.0587532, -0.0117507, -0.00391688)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(-0.0195844, -0.00391687, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(-0.0195844, -0.00391689, -0.00391688)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(-0.0626701, 0, 0.00391688)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(-0.0195844, -0.00391689, 0)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(-0.0156675, -0.00391687, 0)
                                                        Node {
                                                            id: joint_22
                                                            objectName: "joint_22"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_23
                                                objectName: "joint_23"
                                                position: Qt.vector3d(-0.0626701, 0.0117507, 0.00783377)
                                                Node {
                                                    id: joint_24
                                                    objectName: "joint_24"
                                                    position: Qt.vector3d(-0.0156675, -0.00391689, 0)
                                                    Node {
                                                        id: joint_25
                                                        objectName: "joint_25"
                                                        position: Qt.vector3d(-0.0156675, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(-0.0548364, 0.0195844, 0.00783377)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(-0.0156675, 0, 0)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(-0.0117506, 0, 0)
                                                        Node {
                                                            id: joint_29
                                                            objectName: "joint_29"
                                                            position: Qt.vector3d(-0.0117506, 0, 0)
                                                        }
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
                                position: Qt.vector3d(0.0430857, 0.0822545, 0.00783377)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(0.0822545, -0.0274182, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(0.11359, -0.0430857, 0.00783376)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(0.156675, -0.0156675, -0.0195844)
                                            Node {
                                                id: joint_34
                                                objectName: "joint_34"
                                                position: Qt.vector3d(0.0195844, -0.0195844, -0.00783376)
                                                Node {
                                                    id: joint_35
                                                    objectName: "joint_35"
                                                    position: Qt.vector3d(0.0195844, -0.0156675, -0.00783376)
                                                    Node {
                                                        id: joint_36
                                                        objectName: "joint_36"
                                                        position: Qt.vector3d(0.0195844, -0.0117507, -0.00391688)
                                                        Node {
                                                            id: joint_37
                                                            objectName: "joint_37"
                                                            position: Qt.vector3d(0.0117506, -0.00391687, -0.00783377)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_38
                                                objectName: "joint_38"
                                                position: Qt.vector3d(0.0587532, -0.0117507, -0.00783376)
                                                Node {
                                                    id: joint_39
                                                    objectName: "joint_39"
                                                    position: Qt.vector3d(0.0195844, -0.00391687, 0)
                                                    Node {
                                                        id: joint_40
                                                        objectName: "joint_40"
                                                        position: Qt.vector3d(0.0195844, -0.00391689, -0.00391688)
                                                        Node {
                                                            id: joint_41
                                                            objectName: "joint_41"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(0.0626701, 0, 0)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(0.0195844, -0.00391689, 0)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(0.0156675, -0.00391687, 0)
                                                        Node {
                                                            id: joint_45
                                                            objectName: "joint_45"
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(0.0626701, 0.0117507, 0.00391688)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(0.0156675, -0.00391689, 0)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(0.0156675, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_49
                                                objectName: "joint_49"
                                                position: Qt.vector3d(0.0548363, 0.0195844, 0.00391688)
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
                    position: Qt.vector3d(-0.066587, -0.0313351, 0)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(-0.0548364, -0.191927, 0.00783376)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(-0.0235013, -0.156675, -0.00391688)
                            Node {
                                id: joint_56
                                objectName: "joint_56"
                                position: Qt.vector3d(-0.0274182, -0.0587533, -0.0822545)
                                Node {
                                    id: joint_57
                                    objectName: "joint_57"
                                    position: Qt.vector3d(-0.00391689, -0.00391689, -0.0352519)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(0.066587, -0.0313351, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(0.0548364, -0.191927, 0.00783376)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(0.0235013, -0.156675, 0)
                            Node {
                                id: joint_61
                                objectName: "joint_61"
                                position: Qt.vector3d(0.0274182, -0.0587533, -0.0861714)
                                Node {
                                    id: joint_62
                                    objectName: "joint_62"
                                    position: Qt.vector3d(0.00391687, -0.00391689, -0.0352519)
                                }
                            }
                        }
                    }
                }
            }
        }
        Node {
            id: joint_50
            objectName: "joint_50"
            position: Qt.vector3d(0.46808, 0.200742, 0.023766)
            Node {
                id: joint_51
                objectName: "joint_51"
                position: Qt.vector3d(0.0117507, 1.49012e-08, 0)
                Node {
                    id: joint_52
                    objectName: "joint_52"
                    position: Qt.vector3d(0.0117506, 0, 0)
                }
            }
        }
        Model {
            id: node2_rig_mesh
            objectName: "2_rig_mesh"
            source: "meshes/meshes_0__mesh.mesh"
            pickable: true
            skin: skin
            materials: [
                qtmesh_gen3d_1_1795995867356_mesh_mat_material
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
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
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
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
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
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine3
            property: "rotation"
            keyframeSource: "animations/spine3_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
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
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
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
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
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
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine3
            property: "rotation"
            keyframeSource: "animations/spine3_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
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
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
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
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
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
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine3
            property: "rotation"
            keyframeSource: "animations/spine3_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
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
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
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
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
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
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine3
            property: "rotation"
            keyframeSource: "animations/spine3_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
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
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_4.qad"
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
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_4.qad"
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
            target: rightArm
            property: "rotation"
            keyframeSource: "animations/rightArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightShoulder
            property: "rotation"
            keyframeSource: "animations/rightShoulder_rotation_4.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_4.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine3
            property: "rotation"
            keyframeSource: "animations/spine3_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_4.qad"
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
    }
}
