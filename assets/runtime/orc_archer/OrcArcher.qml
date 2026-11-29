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
        id: qtmesh_gen3d_1_1794037466874_diffuse_png_texture
        objectName: "qtmesh_gen3d_1_1794037466874_diffuse.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794037466874_diffuse.png"
    }
    Texture {
        id: qtmesh_gen3d_1_1794037466874_roughness_png_texture
        objectName: "qtmesh_gen3d_1_1794037466874_roughness.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794037466874_roughness.png"
    }
    Texture {
        id: qtmesh_gen3d_1_1794037466874_normal_png_texture
        objectName: "qtmesh_gen3d_1_1794037466874_normal.png"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794037466874_normal.png"
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1794037466874_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1794037466874_mesh_mat"
        baseColorMap: qtmesh_gen3d_1_1794037466874_diffuse_png_texture
        metalnessMap: qtmesh_gen3d_1_1794037466874_roughness_png_texture
        roughnessMap: qtmesh_gen3d_1_1794037466874_roughness_png_texture
        roughness: 1
        normalMap: qtmesh_gen3d_1_1794037466874_normal_png_texture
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
            leftForeArm,
            rightShoulder,
            rightArm,
            rightForeArm,
            leftHand,
            rightHand,
            leftUpLeg,
            rightUpLeg,
            joint_11,
            joint_31,
            joint_35,
            joint_45,
            leftLeg,
            rightLeg,
            spine3,
            joint_12,
            joint_15,
            joint_18,
            joint_21,
            joint_24,
            joint_32,
            joint_36,
            joint_39,
            joint_42,
            joint_46,
            leftFoot,
            rightFoot,
            neck,
            joint_13,
            joint_16,
            joint_19,
            joint_22,
            joint_25,
            joint_33,
            joint_37,
            joint_40,
            joint_43,
            joint_47,
            joint_52,
            joint_57,
            head,
            joint_14,
            joint_17,
            joint_20,
            joint_23,
            joint_26,
            joint_34,
            joint_38,
            joint_41,
            joint_44,
            joint_48,
            joint_53,
            joint_58
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.0372437, 0, 0, 1, -0.000817881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.0920902, 0, 0, 1, 0.00309973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.15869, 0, 0, 1, 0.00701733, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.233124, 0, 0, 1, 0.0109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0374799, 0, 1, 0, -0.303641, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.100162, 0, 1, 0, -0.284053, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.225525, 0, 1, 0, -0.240959, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0330371, 0, 1, 0, -0.303641, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0957188, 0, 1, 0, -0.284053, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.221082, 0, 1, 0, -0.240959, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.382229, 0, 1, 0, -0.233124, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.377787, 0, 1, 0, -0.233124, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0570679, 0, 1, 0, -0.00590288, 0, 0, 1, -0.000817881, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0526251, 0, 1, 0, -0.00590288, 0, 0, 1, 0.00309973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.401817, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.397375, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.432633, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.428715, 0, 1, 0, -0.213536, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.107997, 0, 1, 0, 0.233071, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.103554, 0, 1, 0, 0.233071, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.315394, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.417488, 0, 1, 0, -0.260547, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437076, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437076, 0, 1, 0, -0.237042, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.437076, 0, 1, 0, -0.225289, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.433158, 0, 1, 0, -0.213536, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.413045, 0, 1, 0, -0.260547, 0, 0, 1, 0.0148525, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.448303, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.432633, 0, 1, 0, -0.237042, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.432633, 0, 1, 0, -0.225289, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.444386, 0, 1, 0, -0.209618, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139338, 0, 1, 0, 0.444622, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134895, 0, 1, 0, 0.444622, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.350652, 0, 0, 1, 0.0109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.429241, 0, 1, 0, -0.276218, 0, 0, 1, 0.0109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452746, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.456664, 0, 1, 0, -0.237042, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452746, 0, 1, 0, -0.225289, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448829, 0, 1, 0, -0.209618, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424798, 0, 1, 0, -0.276218, 0, 0, 1, 0.0109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.463974, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.452221, 0, 1, 0, -0.237042, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.448303, 0, 1, 0, -0.225289, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.456139, 0, 1, 0, -0.205701, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162843, 0, 1, 0, 0.495551, 0, 0, 1, -0.039994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158401, 0, 1, 0, 0.495551, 0, 0, 1, -0.039994, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00222141, 0, 1, 0, -0.479933, 0, 0, 1, 0.00309973, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.440993, 0, 1, 0, -0.284053, 0, 0, 1, 0.0109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468417, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.472334, 0, 1, 0, -0.233124, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.468417, 0, 1, 0, -0.221371, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.460581, 0, 1, 0, -0.205701, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.436551, 0, 1, 0, -0.284053, 0, 0, 1, 0.0109349, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.475727, 0, 1, 0, -0.248795, 0, 0, 1, 0.0187702, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.467891, 0, 1, 0, -0.233124, 0, 0, 1, 0.0266054, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.463974, 0, 1, 0, -0.221371, 0, 0, 1, 0.030523, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.463974, 0, 1, 0, -0.205701, 0, 0, 1, 0.0344406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170679, 0, 1, 0, 0.495551, 0, 0, 1, -0.0870052, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.166236, 0, 1, 0, 0.495551, 0, 0, 1, -0.0870052, 0, 0, 0, 1)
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
                position: Qt.vector3d(0.00222141, 0.0372437, 0.000817881)
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0548465, -0.00391761)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0665993, -0.00391761)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0744345, -0.00391761)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0822698, -0.00391761)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.0352585, 0.00391761)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.129281, 0.00783521)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(0.0352585, 0.0705169, -0.00391761)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(0.0626817, -0.0195881, 0)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(0.125363, -0.0430937, -0.0117528)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(0.156704, -0.00783522, 0)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(0.0195881, 0.0156704, 0.00783521)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(0.0156704, 0.0117528, 0.00391761)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(0.0117528, 0.0156704, 0.00391761)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(0.0117528, 0.00783521, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(0.0548465, 0.0156704, 0.00783521)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(0.0156704, 0, 0)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(0.0156704, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_18
                                                objectName: "joint_18"
                                                position: Qt.vector3d(0.0548465, 0.0039176, 0)
                                                Node {
                                                    id: joint_19
                                                    objectName: "joint_19"
                                                    position: Qt.vector3d(0.0195881, 0, 0)
                                                    Node {
                                                        id: joint_20
                                                        objectName: "joint_20"
                                                        position: Qt.vector3d(0.0156704, -0.0039176, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_21
                                                objectName: "joint_21"
                                                position: Qt.vector3d(0.0548465, -0.00783521, -0.00391761)
                                                Node {
                                                    id: joint_22
                                                    objectName: "joint_22"
                                                    position: Qt.vector3d(0.0156704, 0, 0)
                                                    Node {
                                                        id: joint_23
                                                        objectName: "joint_23"
                                                        position: Qt.vector3d(0.0156704, -0.0039176, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_24
                                                objectName: "joint_24"
                                                position: Qt.vector3d(0.0509289, -0.019588, -0.00783521)
                                                Node {
                                                    id: joint_25
                                                    objectName: "joint_25"
                                                    position: Qt.vector3d(0.0156704, -0.0039176, 0)
                                                    Node {
                                                        id: joint_26
                                                        objectName: "joint_26"
                                                        position: Qt.vector3d(0.0117528, -0.0039176, 0)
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
                                position: Qt.vector3d(-0.0352585, 0.0705169, -0.00391761)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(-0.0626817, -0.0195881, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(-0.125363, -0.0430937, -0.0117528)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(-0.156704, -0.00783522, 0)
                                            Node {
                                                id: joint_31
                                                objectName: "joint_31"
                                                position: Qt.vector3d(-0.0195881, 0.0156704, 0.00783521)
                                                Node {
                                                    id: joint_32
                                                    objectName: "joint_32"
                                                    position: Qt.vector3d(-0.0156704, 0.0117528, 0.00391761)
                                                    Node {
                                                        id: joint_33
                                                        objectName: "joint_33"
                                                        position: Qt.vector3d(-0.0117528, 0.0156704, 0.00391761)
                                                        Node {
                                                            id: joint_34
                                                            objectName: "joint_34"
                                                            position: Qt.vector3d(-0.0117528, 0.00783521, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_35
                                                objectName: "joint_35"
                                                position: Qt.vector3d(-0.0548465, 0.0156704, 0.00783521)
                                                Node {
                                                    id: joint_36
                                                    objectName: "joint_36"
                                                    position: Qt.vector3d(-0.0156704, 0, 0)
                                                    Node {
                                                        id: joint_37
                                                        objectName: "joint_37"
                                                        position: Qt.vector3d(-0.0156704, 0, 0)
                                                        Node {
                                                            id: joint_38
                                                            objectName: "joint_38"
                                                            position: Qt.vector3d(-0.0117528, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_39
                                                objectName: "joint_39"
                                                position: Qt.vector3d(-0.0548465, 0.0039176, 0)
                                                Node {
                                                    id: joint_40
                                                    objectName: "joint_40"
                                                    position: Qt.vector3d(-0.0195881, 0, 0)
                                                    Node {
                                                        id: joint_41
                                                        objectName: "joint_41"
                                                        position: Qt.vector3d(-0.0156704, -0.0039176, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(-0.0548465, -0.00783521, -0.00391761)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(-0.0156704, 0, 0)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(-0.0156704, -0.0039176, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_45
                                                objectName: "joint_45"
                                                position: Qt.vector3d(-0.0509289, -0.019588, -0.00783521)
                                                Node {
                                                    id: joint_46
                                                    objectName: "joint_46"
                                                    position: Qt.vector3d(-0.0156704, -0.0039176, 0)
                                                    Node {
                                                        id: joint_47
                                                        objectName: "joint_47"
                                                        position: Qt.vector3d(-0.0117528, -0.0039176, 0)
                                                        Node {
                                                            id: joint_48
                                                            objectName: "joint_48"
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
                }
                Node {
                    id: leftUpLeg
                    objectName: "LeftUpLeg"
                    position: Qt.vector3d(0.0548465, -0.0313409, 0)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(0.0509289, -0.238974, -0.0156704)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(0.0313409, -0.211551, -0.0156704)
                            Node {
                                id: joint_52
                                objectName: "joint_52"
                                position: Qt.vector3d(0.0235056, -0.0509289, 0.0705169)
                                Node {
                                    id: joint_53
                                    objectName: "joint_53"
                                    position: Qt.vector3d(0.00783521, 0, 0.0470113)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(-0.0548465, -0.0313409, -0.00391761)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(-0.0509289, -0.238974, -0.0117528)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(-0.0313409, -0.211551, -0.0156704)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(-0.0235057, -0.0509289, 0.0705169)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(-0.00783521, 0, 0.0470113)
                                }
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
                qtmesh_gen3d_1_1794037466874_mesh_mat_material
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
            target: joint_48
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00783521, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0431599, -0.0306023, 0.158709)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, -0.0214252, -0.0291727, 0.106361)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0257235, 0.0405695, -0.15763)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, -0.0268769, 0.0165566, -0.18459)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97263, -0.00779878, 0.0214647, 0.231236)
            }
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968286, -0.175525, 0.0207943, -0.176579)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989464, 0.0133747, 0.0315338, 0.140669)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.816585, 0.173464, 0.00955511, 0.550462)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.997491, -0.0309885, 0.0591218, 0.0235918)
            }
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993457, -0.0325137, 0.102503, 0.0384639)
            }
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.854744, 0.121263, 0.0753888, -0.499024)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.963828, -0.17324, -0.0181688, 0.201728)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.9938, -0.0186806, 0.0201087, 0.107739)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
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
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996758, -0.0341276, 0.0549331, -0.047875)
            }
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_0.qad"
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
            target: joint_48
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00783521, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0431599, -0.0306023, 0.158709)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, -0.0214251, -0.0291726, 0.106361)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0257235, 0.0405696, -0.15763)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968286, -0.175525, 0.0207943, -0.176579)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            keyframeSource: "animations/joint_32_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.997491, -0.0309885, 0.0591217, 0.0235918)
            }
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            keyframeSource: "animations/joint_15_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.854744, 0.121263, 0.0753887, -0.499024)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            keyframeSource: "animations/joint_13_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.998376, 0.0188358, -0.0476612, 0.0248944)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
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
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996758, -0.0341276, 0.0549331, -0.0478751)
            }
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_1.qad"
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
            target: joint_48
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00783521, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0431599, -0.0306023, 0.158709)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, -0.0214252, -0.0291728, 0.106361)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0257236, 0.0405695, -0.15763)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, -0.0268769, 0.0165566, -0.18459)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97263, -0.00779879, 0.0214648, 0.231236)
            }
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968286, -0.175525, 0.0207942, -0.17658)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989464, 0.0133747, 0.0315338, 0.140669)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            keyframeSource: "animations/joint_32_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993457, -0.0325137, 0.102503, 0.0384638)
            }
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.854744, 0.121263, 0.0753888, -0.499024)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.963828, -0.17324, -0.0181687, 0.201728)
            }
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.998376, 0.0188357, -0.0476612, 0.0248944)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.9938, -0.0186805, 0.0201086, 0.107739)
            }
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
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
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996758, -0.0341276, 0.054933, -0.0478749)
            }
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_2.qad"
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
            target: joint_48
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00783521, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0431599, -0.0306023, 0.158709)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, -0.0214252, -0.0291727, 0.106361)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0257235, 0.0405695, -0.15763)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, -0.0268769, 0.0165566, -0.18459)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968286, -0.175525, 0.0207943, -0.176579)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            keyframeSource: "animations/joint_32_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993457, -0.0325138, 0.102503, 0.038464)
            }
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.854744, 0.121263, 0.0753889, -0.499024)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            keyframeSource: "animations/joint_13_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            keyframeSource: "animations/joint_36_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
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
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996758, -0.0341277, 0.0549332, -0.047875)
            }
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_3.qad"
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
            target: joint_48
            property: "position"
            Keyframe {
                frame: 0
                value: Qt.vector3d(-0.00783521, 0, 0)
            }
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0431598, -0.0306023, 0.158709)
            }
        }
        KeyframeGroup {
            target: joint_44
            property: "rotation"
            keyframeSource: "animations/joint_44_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_41
            property: "rotation"
            keyframeSource: "animations/joint_41_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_38
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993669, -0.0214251, -0.0291726, 0.106361)
            }
        }
        KeyframeGroup {
            target: joint_34
            property: "rotation"
            keyframeSource: "animations/joint_34_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_26
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0257235, 0.0405695, -0.15763)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.982309, -0.0268769, 0.0165565, -0.18459)
            }
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            keyframeSource: "animations/joint_43_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_40
            property: "rotation"
            keyframeSource: "animations/joint_40_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_33
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.968286, -0.175525, 0.0207943, -0.176579)
            }
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            keyframeSource: "animations/joint_22_rotation_4.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_46
            property: "rotation"
            keyframeSource: "animations/joint_46_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_42
            property: "rotation"
            keyframeSource: "animations/joint_42_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            keyframeSource: "animations/joint_39_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_32
            property: "rotation"
            keyframeSource: "animations/joint_32_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_15
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.993457, -0.0325138, 0.102503, 0.0384639)
            }
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.854744, 0.121263, 0.0753888, -0.499024)
            }
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            keyframeSource: "animations/joint_13_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            keyframeSource: "animations/joint_20_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.998376, 0.0188358, -0.0476611, 0.0248945)
            }
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_4.qad"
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
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_4.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.996758, -0.0341276, 0.0549331, -0.047875)
            }
        }
        KeyframeGroup {
            target: joint_19
            property: "rotation"
            keyframeSource: "animations/joint_19_rotation_4.qad"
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
