// Authored campaign mission: declarative objectives, geometry and story beats.
.pragma library

var mission = {
    "id": "m4_ashlands",
    "format": 1,
    "kind": "campaign",
    "title": "mission.m4.title",
    "description": "mission.m4.tagline",
    "briefing": {
        "intro": "m4.brief",
        "illustration": "assets/runtime/illustrations/m4_ashlands.jpg"
    },
    "map": {
        "size": 64,
        "camera": {
            "x": 18,
            "z": 49,
            "yaw": 0,
            "pitch": 52,
            "distance": 30
        }
    },
    "player": {
        "iron": 0
    },
    "enemy": null,
    "entities": [
        {
            "type": "goblin_worker",
            "x": 10,
            "z": 52,
            "team": "player",
            "tag": "escort_a"
        },
        {
            "type": "goblin_worker",
            "x": 12,
            "z": 54,
            "team": "player",
            "tag": "escort_b"
        },
        {
            "type": "orc_warrior",
            "x": 14,
            "z": 50,
            "team": "player",
            "tag": "rukhar"
        },
        {
            "type": "orc_warrior",
            "x": 16,
            "z": 51,
            "team": "player"
        },
        {
            "type": "orc_warrior",
            "x": 12,
            "z": 49,
            "team": "player"
        },
        {
            "type": "orc_archer",
            "x": 15,
            "z": 54,
            "team": "player"
        },
        {
            "type": "orc_archer",
            "x": 18,
            "z": 53,
            "team": "player"
        },
        {
            "type": "prisoner_cage",
            "x": 24,
            "z": 34,
            "team": "neutral",
            "tag": "cage_a"
        },
        {
            "type": "goblin_worker",
            "x": 24,
            "z": 34,
            "team": "neutral",
            "tag": "prisoner_a"
        },
        {
            "type": "orc_warrior",
            "x": 24,
            "z": 29,
            "team": "enemy",
            "tag": "warden_a"
        },
        {
            "type": "orc_archer",
            "x": 21,
            "z": 29,
            "team": "enemy"
        },
        {
            "type": "prisoner_cage",
            "x": 48,
            "z": 32,
            "team": "neutral",
            "tag": "cage_b"
        },
        {
            "type": "orc_archer",
            "x": 48,
            "z": 32,
            "team": "neutral",
            "tag": "prisoner_b"
        },
        {
            "type": "orc_warrior",
            "x": 47,
            "z": 27,
            "team": "enemy",
            "tag": "warden_b"
        },
        {
            "type": "orc_archer",
            "x": 51,
            "z": 28,
            "team": "enemy"
        },
        {
            "type": "orc_warrior",
            "x": 43,
            "z": 18,
            "team": "enemy"
        },
        {
            "type": "steam_vent",
            "x": 35,
            "z": 27,
            "team": "neutral",
            "tag": "vent"
        },
        {
            "type": "rocks_large",
            "x": 29,
            "z": 23,
            "team": "neutral"
        },
        {
            "type": "dead_tree",
            "x": 17,
            "z": 38,
            "team": "neutral"
        },
        {
            "type": "dead_tree",
            "x": 49,
            "z": 45,
            "team": "neutral"
        },
        {
            "type": "broken_cart",
            "x": 31,
            "z": 41,
            "team": "neutral"
        },
        {
            "type": "clan_fortress",
            "x": 53,
            "z": 10,
            "team": "neutral",
            "tag": "haven",
            "productionEnabled": false
        }
    ],
    "objectives": [
        {
            "id": "rescue",
            "text": "campaign.obj.rescue"
        },
        {
            "id": "escort",
            "text": "campaign.obj.escort",
            "hidden": true,
            "target": 2
        },
        {
            "id": "extra",
            "text": "campaign.obj.all_prisoners",
            "optional": true
        }
    ],
    "triggers": [
        {
            "id": "intro",
            "when": {
                "type": "missionStarted"
            },
            "actions": [
                {
                    "type": "showDialogue",
                    "speaker": "speaker.rukhar",
                    "text": "m4.intro"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "m4.reply"
                }
            ]
        },
        {
            "id": "rescue",
            "when": {
                "type": "entityDestroyed",
                "tag": "warden_a"
            },
            "actions": [
                {
                    "type": "removeObstacle",
                    "tag": "cage_a"
                },
                {
                    "type": "setOwner",
                    "tag": "prisoner_a",
                    "team": "player"
                },
                {
                    "type": "completeObjective",
                    "id": "rescue"
                },
                {
                    "type": "addObjective",
                    "id": "escort"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "m4.rescued"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m4_ashlands_rescue"
                }
            ]
        },
        {
            "id": "extra",
            "when": {
                "type": "entityDestroyed",
                "tag": "warden_b"
            },
            "actions": [
                {
                    "type": "removeObstacle",
                    "tag": "cage_b"
                },
                {
                    "type": "setOwner",
                    "tag": "prisoner_b",
                    "team": "player"
                },
                {
                    "type": "completeObjective",
                    "id": "extra"
                }
            ]
        },
        {
            "id": "vent_warning",
            "when": {
                "type": "unitEnteredRegion",
                "team": "player",
                "region": {
                    "x": 28,
                    "z": 21,
                    "w": 14,
                    "d": 14
                }
            },
            "actions": [
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "campaign.hazard"
                }
            ]
        },
        {
            "id": "escort_a_safe",
            "when": {
                "type": "unitEnteredRegion",
                "tag": "escort_a",
                "team": "player",
                "region": {
                    "x": 44,
                    "z": 2,
                    "w": 19,
                    "d": 19
                }
            },
            "actions": [
                {
                    "type": "progressObjective",
                    "id": "escort",
                    "delta": 1
                },
                {
                    "type": "setOwner",
                    "tag": "haven",
                    "team": "player"
                }
            ],
            "requires": [
                "rescue"
            ]
        },
        {
            "id": "escort_a_lost",
            "when": {
                "type": "entityDestroyed",
                "tag": "escort_a"
            },
            "actions": [
                {
                    "type": "endMission",
                    "result": "defeat"
                }
            ]
        },
        {
            "id": "escort_b_safe",
            "when": {
                "type": "unitEnteredRegion",
                "tag": "escort_b",
                "team": "player",
                "region": {
                    "x": 44,
                    "z": 2,
                    "w": 19,
                    "d": 19
                }
            },
            "actions": [
                {
                    "type": "progressObjective",
                    "id": "escort",
                    "delta": 1
                },
                {
                    "type": "setOwner",
                    "tag": "haven",
                    "team": "player"
                }
            ],
            "requires": [
                "rescue"
            ]
        },
        {
            "id": "escort_b_lost",
            "when": {
                "type": "entityDestroyed",
                "tag": "escort_b"
            },
            "actions": [
                {
                    "type": "endMission",
                    "result": "defeat"
                }
            ]
        }
    ],
    "medals": {
        "steel": {
            "optionalAll": true
        },
        "gold": {
            "optionalAll": true,
            "time": 1200
        }
    },
    "outcome": {
        "victory": "m4.victory",
        "defeat": "m4.defeat"
    },
    "hazards": [
        {
            "tag": "vent",
            "x": 35,
            "z": 27,
            "cycle": 8,
            "warning": 2,
            "active": 2,
            "radius": 4.5,
            "damagePerSecond": 12
        }
    ]
}
