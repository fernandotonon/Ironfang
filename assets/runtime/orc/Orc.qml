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
        id: qtmesh_gen3d_1_1794036832806_diffuse_png_texture
        objectName: "qtmesh_gen3d_1_1794036832806_diffuse.jpg"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794036832806_diffuse.jpg"
    }
    Texture {
        id: qtmesh_gen3d_1_1794036832806_roughness_png_texture
        objectName: "qtmesh_gen3d_1_1794036832806_roughness.jpg"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794036832806_roughness.jpg"
    }
    Texture {
        id: qtmesh_gen3d_1_1794036832806_normal_png_texture
        objectName: "qtmesh_gen3d_1_1794036832806_normal.jpg"
        generateMipmaps: true
        mipFilter: Texture.Linear
        source: "maps/qtmesh_gen3d_1_1794036832806_normal.jpg"
    }
    PrincipledMaterial {
        id: qtmesh_gen3d_1_1794036832806_mesh_mat_material
        objectName: "qtmesh_gen3d_1_1794036832806_mesh_mat"
        baseColorMap: qtmesh_gen3d_1_1794036832806_diffuse_png_texture
        metalnessMap: qtmesh_gen3d_1_1794036832806_roughness_png_texture
        roughnessMap: qtmesh_gen3d_1_1794036832806_roughness_png_texture
        roughness: 1
        normalMap: qtmesh_gen3d_1_1794036832806_normal_png_texture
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
            joint_19,
            joint_34,
            leftLeg,
            rightLeg,
            spine3,
            joint_12,
            joint_20,
            joint_35,
            joint_38,
            joint_42,
            leftFoot,
            rightFoot,
            neck,
            joint_13,
            joint_15,
            joint_21,
            joint_36,
            joint_39,
            joint_43,
            joint_46,
            joint_57,
            joint_62,
            head,
            joint_14,
            joint_16,
            joint_22,
            joint_23,
            joint_26,
            joint_37,
            joint_40,
            joint_44,
            joint_47,
            joint_50,
            joint_58,
            joint_63
        ]
        inverseBindPoses: [
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, 0.00520712, 0, 0, 1, -0.00878727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, -0.0612905, 0, 0, 1, -0.00878727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, -0.139523, 0, 0, 1, -0.000964014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, -0.225579, 0, 0, 1, 0.00685924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0413875, 0, 1, 0, -0.303811, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.123532, 0, 1, 0, -0.268607, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.229146, 0, 1, 0, -0.194286, 0, 0, 1, 0.0420639, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.036845, 0, 1, 0, -0.303811, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.118989, 0, 1, 0, -0.268607, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.224603, 0, 1, 0, -0.194286, 0, 0, 1, 0.0459755, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.393434, 0, 1, 0, -0.170816, 0, 0, 1, 0.030329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.388891, 0, 1, 0, -0.170816, 0, 0, 1, 0.030329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.0648573, 0, 1, 0, 0.0443234, 0, 0, 1, -0.00878727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.0603147, 0, 1, 0, 0.0443234, 0, 0, 1, -0.00878727, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.412992, 0, 1, 0, -0.15517, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.45602, 0, 1, 0, -0.166904, 0, 0, 1, 0.0225057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.408449, 0, 1, 0, -0.15517, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.115708, 0, 1, 0, 0.25164, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.111166, 0, 1, 0, 0.25164, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, -0.323369, 0, 0, 1, 0.0107709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.428638, 0, 1, 0, -0.139523, 0, 0, 1, 0.0107709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.471666, 0, 1, 0, -0.170816, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.424096, 0, 1, 0, -0.139523, 0, 0, 1, 0.0107709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.447566, 0, 1, 0, -0.15517, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.451477, 0, 1, 0, -0.166904, 0, 0, 1, 0.0225057, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.139178, 0, 1, 0, 0.423751, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.134636, 0, 1, 0, 0.423751, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, -0.354662, 0, 0, 1, 0.00685924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.448197, 0, 1, 0, -0.123877, 0, 0, 1, -0.000964014, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452108, 0, 1, 0, -0.15517, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.487313, 0, 1, 0, -0.170816, 0, 0, 1, 0.0146825, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.439742, 0, 1, 0, -0.123877, 0, 0, 1, 0.00294761, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.467124, 0, 1, 0, -0.15517, 0, 0, 1, 0.0107709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.467124, 0, 1, 0, -0.166904, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.451477, 0, 1, 0, -0.178639, 0, 0, 1, 0.030329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.162648, 0, 1, 0, 0.482425, 0, 0, 1, -0.0752849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.158105, 0, 1, 0, 0.482425, 0, 0, 1, -0.0752849, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.00227127, 0, 1, 0, -0.483746, 0, 0, 1, 0.0342406, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.459931, 0, 1, 0, -0.116053, 0, 0, 1, -0.00487564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.471666, 0, 1, 0, -0.15517, 0, 0, 1, 0.0107709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.499048, 0, 1, 0, -0.170816, 0, 0, 1, 0.0107709, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.45602, 0, 1, 0, -0.178639, 0, 0, 1, 0.030329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.452108, 0, 1, 0, -0.190374, 0, 0, 1, 0.0381522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.455389, 0, 1, 0, -0.116053, 0, 0, 1, -0.00487564, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.48277, 0, 1, 0, -0.15517, 0, 0, 1, 0.00685924, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.48277, 0, 1, 0, -0.170816, 0, 0, 1, 0.0185941, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.467124, 0, 1, 0, -0.178639, 0, 0, 1, 0.030329, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.447566, 0, 1, 0, -0.190374, 0, 0, 1, 0.0381522, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, -0.170471, 0, 1, 0, 0.486337, 0, 0, 1, -0.130048, 0, 0, 0, 1),
            Qt.matrix4x4(1, 0, 0, 0.165929, 0, 1, 0, 0.486337, 0, 0, 1, -0.130048, 0, 0, 0, 1)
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
                Node {
                    id: spine
                    objectName: "Spine"
                    position: Qt.vector3d(0, 0.0664976, 0)
                    Node {
                        id: spine1
                        objectName: "Spine1"
                        position: Qt.vector3d(0, 0.0782325, -0.00782325)
                        Node {
                            id: spine2
                            objectName: "Spine2"
                            position: Qt.vector3d(0, 0.0860558, -0.00782325)
                            Node {
                                id: spine3
                                objectName: "Spine3"
                                position: Qt.vector3d(0, 0.0977906, -0.00391163)
                                Node {
                                    id: neck
                                    objectName: "Neck"
                                    position: Qt.vector3d(0, 0.031293, 0.00391163)
                                    Node {
                                        id: head
                                        objectName: "Head"
                                        position: Qt.vector3d(0, 0.129084, -0.0273814)
                                    }
                                }
                            }
                            Node {
                                id: leftShoulder
                                objectName: "LeftShoulder"
                                position: Qt.vector3d(0.0391163, 0.0782325, -0.00782325)
                                Node {
                                    id: leftArm
                                    objectName: "LeftArm"
                                    position: Qt.vector3d(0.0821441, -0.0352046, -0.00391163)
                                    Node {
                                        id: leftForeArm
                                        objectName: "LeftForeArm"
                                        position: Qt.vector3d(0.105614, -0.0743209, -0.0234698)
                                        Node {
                                            id: leftHand
                                            objectName: "LeftHand"
                                            position: Qt.vector3d(0.164288, -0.0234698, 0.0117349)
                                            Node {
                                                id: joint_11
                                                objectName: "joint_11"
                                                position: Qt.vector3d(0.0195581, -0.0156465, 0.0117349)
                                                Node {
                                                    id: joint_12
                                                    objectName: "joint_12"
                                                    position: Qt.vector3d(0.0156465, -0.0156465, 0.00782325)
                                                    Node {
                                                        id: joint_13
                                                        objectName: "joint_13"
                                                        position: Qt.vector3d(0.0195581, -0.0156465, 0.0117349)
                                                        Node {
                                                            id: joint_14
                                                            objectName: "joint_14"
                                                            position: Qt.vector3d(0.0117349, -0.00782325, 0.00391163)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_15
                                                objectName: "joint_15"
                                                position: Qt.vector3d(0.0586744, -0.0156465, 0.0156465)
                                                Node {
                                                    id: joint_16
                                                    objectName: "joint_16"
                                                    position: Qt.vector3d(0.0195581, 0, 0.00391163)
                                                    Node {
                                                        id: joint_17
                                                        objectName: "joint_17"
                                                        position: Qt.vector3d(0.0156465, 0, 0.00391163)
                                                        Node {
                                                            id: joint_18
                                                            objectName: "joint_18"
                                                            position: Qt.vector3d(0.0117349, 0, 0.00391163)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_19
                                                objectName: "joint_19"
                                                position: Qt.vector3d(0.062586, -0.00391161, 0.00782325)
                                                Node {
                                                    id: joint_20
                                                    objectName: "joint_20"
                                                    position: Qt.vector3d(0.0156465, 0.00391161, 0.00391163)
                                                    Node {
                                                        id: joint_21
                                                        objectName: "joint_21"
                                                        position: Qt.vector3d(0.0156465, 0, 0.00391163)
                                                        Node {
                                                            id: joint_22
                                                            objectName: "joint_22"
                                                            position: Qt.vector3d(0.0117349, 0, 0.00391163)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_23
                                                objectName: "joint_23"
                                                position: Qt.vector3d(0.062586, 0.00782326, 0)
                                                Node {
                                                    id: joint_24
                                                    objectName: "joint_24"
                                                    position: Qt.vector3d(0.0156465, 0, 0)
                                                    Node {
                                                        id: joint_25
                                                        objectName: "joint_25"
                                                        position: Qt.vector3d(0.0156465, 0, 0)
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_26
                                                objectName: "joint_26"
                                                position: Qt.vector3d(0.0586744, 0.0195581, -0.00782325)
                                                Node {
                                                    id: joint_27
                                                    objectName: "joint_27"
                                                    position: Qt.vector3d(0.0117349, 0, 0)
                                                    Node {
                                                        id: joint_28
                                                        objectName: "joint_28"
                                                        position: Qt.vector3d(0.0117349, 0, 0)
                                                        Node {
                                                            id: joint_29
                                                            objectName: "joint_29"
                                                            position: Qt.vector3d(0.0117349, 0, 0)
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
                                position: Qt.vector3d(-0.0391163, 0.0782325, -0.00782325)
                                Node {
                                    id: rightArm
                                    objectName: "RightArm"
                                    position: Qt.vector3d(-0.0821441, -0.0352046, 0)
                                    Node {
                                        id: rightForeArm
                                        objectName: "RightForeArm"
                                        position: Qt.vector3d(-0.105614, -0.0743209, -0.031293)
                                        Node {
                                            id: rightHand
                                            objectName: "RightHand"
                                            position: Qt.vector3d(-0.164288, -0.0234698, 0.0156465)
                                            Node {
                                                id: joint_34
                                                objectName: "joint_34"
                                                position: Qt.vector3d(-0.0195581, -0.0156465, 0.0117349)
                                                Node {
                                                    id: joint_35
                                                    objectName: "joint_35"
                                                    position: Qt.vector3d(-0.0156465, -0.0156465, 0.00782325)
                                                    Node {
                                                        id: joint_36
                                                        objectName: "joint_36"
                                                        position: Qt.vector3d(-0.0156465, -0.0156465, 0.00782325)
                                                        Node {
                                                            id: joint_37
                                                            objectName: "joint_37"
                                                            position: Qt.vector3d(-0.0156465, -0.00782325, 0.00782325)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_38
                                                objectName: "joint_38"
                                                position: Qt.vector3d(-0.0586744, -0.0156465, 0.0156465)
                                                Node {
                                                    id: joint_39
                                                    objectName: "joint_39"
                                                    position: Qt.vector3d(-0.0195581, 0, 0.00391163)
                                                    Node {
                                                        id: joint_40
                                                        objectName: "joint_40"
                                                        position: Qt.vector3d(-0.0156465, 0, 0.00391163)
                                                        Node {
                                                            id: joint_41
                                                            objectName: "joint_41"
                                                            position: Qt.vector3d(-0.0156465, 0, 0.00391163)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_42
                                                objectName: "joint_42"
                                                position: Qt.vector3d(-0.062586, -0.00391161, 0.00782325)
                                                Node {
                                                    id: joint_43
                                                    objectName: "joint_43"
                                                    position: Qt.vector3d(-0.0156465, 0, 0.00391163)
                                                    Node {
                                                        id: joint_44
                                                        objectName: "joint_44"
                                                        position: Qt.vector3d(-0.0156465, 0.00391161, 0)
                                                        Node {
                                                            id: joint_45
                                                            objectName: "joint_45"
                                                            position: Qt.vector3d(-0.0156465, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_46
                                                objectName: "joint_46"
                                                position: Qt.vector3d(-0.062586, 0.00782326, 0)
                                                Node {
                                                    id: joint_47
                                                    objectName: "joint_47"
                                                    position: Qt.vector3d(-0.0156465, 0, 0)
                                                    Node {
                                                        id: joint_48
                                                        objectName: "joint_48"
                                                        position: Qt.vector3d(-0.0156465, 0, 0)
                                                        Node {
                                                            id: joint_49
                                                            objectName: "joint_49"
                                                            position: Qt.vector3d(-0.0117349, 0, 0)
                                                        }
                                                    }
                                                }
                                            }
                                            Node {
                                                id: joint_50
                                                objectName: "joint_50"
                                                position: Qt.vector3d(-0.0586744, 0.0195581, -0.00782325)
                                                Node {
                                                    id: joint_51
                                                    objectName: "joint_51"
                                                    position: Qt.vector3d(-0.0117349, 0, 0)
                                                    Node {
                                                        id: joint_52
                                                        objectName: "joint_52"
                                                        position: Qt.vector3d(-0.0117349, 0, 0)
                                                        Node {
                                                            id: joint_53
                                                            objectName: "joint_53"
                                                            position: Qt.vector3d(-0.0117349, 0, 0)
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
                    position: Qt.vector3d(0.062586, -0.0391163, 0)
                    Node {
                        id: leftLeg
                        objectName: "LeftLeg"
                        position: Qt.vector3d(0.0508511, -0.207316, -0.0234698)
                        Node {
                            id: leftFoot
                            objectName: "LeftFoot"
                            position: Qt.vector3d(0.0234698, -0.172112, 0)
                            Node {
                                id: joint_57
                                objectName: "joint_57"
                                position: Qt.vector3d(0.0234698, -0.0586744, 0.0899674)
                                Node {
                                    id: joint_58
                                    objectName: "joint_58"
                                    position: Qt.vector3d(0.00782324, -0.00391161, 0.0547628)
                                }
                            }
                        }
                    }
                }
                Node {
                    id: rightUpLeg
                    objectName: "RightUpLeg"
                    position: Qt.vector3d(-0.062586, -0.0391163, 0)
                    Node {
                        id: rightLeg
                        objectName: "RightLeg"
                        position: Qt.vector3d(-0.0508511, -0.207316, -0.0234698)
                        Node {
                            id: rightFoot
                            objectName: "RightFoot"
                            position: Qt.vector3d(-0.0234697, -0.172112, -0.00391163)
                            Node {
                                id: joint_62
                                objectName: "joint_62"
                                position: Qt.vector3d(-0.0234698, -0.0586744, 0.093879)
                                Node {
                                    id: joint_63
                                    objectName: "joint_63"
                                    position: Qt.vector3d(-0.00782326, -0.00391161, 0.0547628)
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
                qtmesh_gen3d_1_1794036832806_mesh_mat_material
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0374778, -0.0178678, 0.162062)
            }
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.965306, 0.0165116, 0.0934602, 0.243263)
            }
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_0.qad"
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
            target: joint_40
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995379, 0.0230792, 0.0128485, 0.0923177)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0369898, 0.0169906, -0.159681)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.988392, 0.0551783, -0.130262, -0.0553936)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, 0.0575972, -0.028482, -0.196879)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.943216, 0.030559, 0.05774, 0.325693)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984015, 0.0418658, -0.114544, 0.129775)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970178, 0.186, -0.14735, 0.0494689)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.992626, 0.0333925, 0.0219101, -0.114452)
            }
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994208, 0.0578791, 0.0285466, -0.0859345)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983509, 0.0504882, 0.0132446, -0.173162)
            }
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984652, 0.0120375, -0.0169985, -0.173282)
            }
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_0.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_0.qad"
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
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_0.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989272, 0.10923, 0.0453006, 0.0857828)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_0.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.991746, -0.0989399, -0.0194908, -0.0791921)
            }
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985459, -0.0247759, 0.0253067, 0.166184)
            }
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_0.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_0.qad"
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.0374778, -0.0178678, 0.162062)
            }
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            keyframeSource: "animations/joint_47_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_1.qad"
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
            target: joint_29
            property: "rotation"
            keyframeSource: "animations/joint_29_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.988392, 0.0551783, -0.130262, -0.0553937)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995121, 0.039601, -0.088183, -0.01976)
            }
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, 0.057597, -0.0284819, -0.196879)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.943216, 0.0305591, 0.0577401, 0.325693)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984015, 0.0418657, -0.114544, 0.129775)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970178, 0.186, -0.14735, 0.0494691)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.992626, 0.0333925, 0.0219101, -0.114452)
            }
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994208, 0.0578792, 0.0285467, -0.0859346)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_1.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_1.qad"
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
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_1.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989272, 0.109229, 0.0453006, 0.0857829)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_1.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            keyframeSource: "animations/joint_35_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985459, -0.0247759, 0.0253068, 0.166184)
            }
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_1.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_1.qad"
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.037478, -0.0178678, 0.162062)
            }
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.965306, 0.0165117, 0.0934603, 0.243263)
            }
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_2.qad"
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
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0369898, 0.0169906, -0.159681)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.988392, 0.0551783, -0.130262, -0.0553935)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, 0.0575972, -0.0284819, -0.196879)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.943216, 0.0305591, 0.0577401, 0.325693)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984015, 0.0418658, -0.114544, 0.129775)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970178, 0.186, -0.14735, 0.0494691)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.992626, 0.0333926, 0.0219101, -0.114452)
            }
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994208, 0.0578791, 0.0285467, -0.0859344)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_2.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_2.qad"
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
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_2.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989272, 0.10923, 0.0453006, 0.0857828)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_2.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.991746, -0.0989398, -0.0194908, -0.0791921)
            }
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985459, -0.0247759, 0.0253067, 0.166184)
            }
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_2.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_2.qad"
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.037478, -0.0178677, 0.162062)
            }
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.965306, 0.0165117, 0.0934603, 0.243263)
            }
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_3.qad"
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
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0369897, 0.0169906, -0.159681)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.988392, 0.0551783, -0.130262, -0.0553937)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, 0.0575972, -0.028482, -0.196879)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.943216, 0.0305591, 0.0577401, 0.325693)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984015, 0.0418658, -0.114544, 0.129775)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970178, 0.186, -0.14735, 0.0494691)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994209, 0.0578791, 0.0285467, -0.0859345)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            keyframeSource: "animations/joint_17_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_3.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_3.qad"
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
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_3.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989272, 0.10923, 0.0453006, 0.0857828)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_3.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.991746, -0.0989399, -0.0194907, -0.079192)
            }
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985459, -0.0247759, 0.0253067, 0.166184)
            }
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_3.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_3.qad"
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
            target: joint_53
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985907, -0.037478, -0.0178679, 0.162062)
            }
        }
        KeyframeGroup {
            target: joint_52
            property: "rotation"
            keyframeSource: "animations/joint_52_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_51
            property: "rotation"
            keyframeSource: "animations/joint_51_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_49
            property: "rotation"
            keyframeSource: "animations/joint_49_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_48
            property: "rotation"
            keyframeSource: "animations/joint_48_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_47
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.965306, 0.0165117, 0.0934602, 0.243263)
            }
        }
        KeyframeGroup {
            target: joint_45
            property: "rotation"
            keyframeSource: "animations/joint_45_rotation_4.qad"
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
            target: joint_40
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.995379, 0.0230793, 0.0128485, 0.0923177)
            }
        }
        KeyframeGroup {
            target: joint_37
            property: "rotation"
            keyframeSource: "animations/joint_37_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_29
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.986329, -0.0369897, 0.0169906, -0.159681)
            }
        }
        KeyframeGroup {
            target: joint_28
            property: "rotation"
            keyframeSource: "animations/joint_28_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_27
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.988392, 0.0551784, -0.130262, -0.0553938)
            }
        }
        KeyframeGroup {
            target: joint_23
            property: "rotation"
            keyframeSource: "animations/joint_23_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_22
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.97832, 0.0575972, -0.028482, -0.196879)
            }
        }
        KeyframeGroup {
            target: joint_18
            property: "rotation"
            keyframeSource: "animations/joint_18_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_43
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.943216, 0.030559, 0.05774, 0.325693)
            }
        }
        KeyframeGroup {
            target: joint_39
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.984015, 0.0418658, -0.114544, 0.129775)
            }
        }
        KeyframeGroup {
            target: joint_36
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.970178, 0.186, -0.14735, 0.0494692)
            }
        }
        KeyframeGroup {
            target: joint_21
            property: "rotation"
            keyframeSource: "animations/joint_21_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_20
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.994208, 0.0578792, 0.0285467, -0.0859346)
            }
        }
        KeyframeGroup {
            target: rightFoot
            property: "rotation"
            keyframeSource: "animations/rightFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_17
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.983509, 0.0504884, 0.0132446, -0.173162)
            }
        }
        KeyframeGroup {
            target: leftFoot
            property: "rotation"
            keyframeSource: "animations/leftFoot_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightLeg
            property: "rotation"
            keyframeSource: "animations/rightLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_16
            property: "rotation"
            keyframeSource: "animations/joint_16_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftLeg
            property: "rotation"
            keyframeSource: "animations/leftLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_25
            property: "rotation"
            keyframeSource: "animations/joint_25_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightUpLeg
            property: "rotation"
            keyframeSource: "animations/rightUpLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftUpLeg
            property: "rotation"
            keyframeSource: "animations/leftUpLeg_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftHand
            property: "rotation"
            keyframeSource: "animations/leftHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftShoulder
            property: "rotation"
            keyframeSource: "animations/leftShoulder_rotation_4.qad"
        }
        KeyframeGroup {
            target: neck
            property: "rotation"
            keyframeSource: "animations/neck_rotation_4.qad"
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
            target: rightHand
            property: "rotation"
            keyframeSource: "animations/rightHand_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftForeArm
            property: "rotation"
            keyframeSource: "animations/leftForeArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: leftArm
            property: "rotation"
            keyframeSource: "animations/leftArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: head
            property: "rotation"
            keyframeSource: "animations/head_rotation_4.qad"
        }
        KeyframeGroup {
            target: rightForeArm
            property: "rotation"
            keyframeSource: "animations/rightForeArm_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine1
            property: "rotation"
            keyframeSource: "animations/spine1_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_13
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.989272, 0.10923, 0.0453006, 0.0857829)
            }
        }
        KeyframeGroup {
            target: joint_14
            property: "rotation"
            keyframeSource: "animations/joint_14_rotation_4.qad"
        }
        KeyframeGroup {
            target: spine2
            property: "rotation"
            keyframeSource: "animations/spine2_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_35
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.991746, -0.0989399, -0.0194909, -0.0791921)
            }
        }
        KeyframeGroup {
            target: joint_12
            property: "rotation"
            Keyframe {
                frame: 0
                value: Qt.quaternion(0.985459, -0.0247758, 0.0253068, 0.166184)
            }
        }
        KeyframeGroup {
            target: spine
            property: "rotation"
            keyframeSource: "animations/spine_rotation_4.qad"
        }
        KeyframeGroup {
            target: joint_24
            property: "rotation"
            keyframeSource: "animations/joint_24_rotation_4.qad"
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
