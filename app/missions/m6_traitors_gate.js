// Authored campaign mission: declarative objectives, geometry and story beats.
.pragma library

var mission = {
    "id": "m6_traitors_gate",
    "format": 1,
    "kind": "campaign",
    "title": "mission.m6.title",
    "description": "mission.m6.tagline",
    "briefing": {
        "intro": "m6.brief",
        "illustration": "assets/runtime/illustrations/m6_traitors_gate-v1.jpg"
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
        "iron": 450
    },
    "enemy": {
        "producer": "enemy_fortress",
        "target": "player_fortress",
        "waves": {
            "firstWaveDelay": 120,
            "waveInterval": 110,
            "waveBaseSize": 3,
            "waveMaxSize": 7,
            "passiveIncomePerSecond": 1.6,
            "garrisonMin": 1
        }
    },
    "entities": [
        {
            "type": "clan_fortress",
            "x": 11,
            "z": 56,
            "team": "player",
            "tag": "player_fortress",
            "rally": {
                "x": 17,
                "z": 48
            }
        },
        {
            "type": "war_foundry",
            "x": 25,
            "z": 56,
            "team": "player",
            "tag": "player_foundry",
            "rally": {
                "x": 25,
                "z": 47
            }
        },
        {
            "type": "iron_deposit",
            "x": 6,
            "z": 45,
            "team": "neutral",
            "iron": 900
        },
        {
            "type": "iron_deposit",
            "x": 43,
            "z": 55,
            "team": "neutral",
            "iron": 1000
        },
        {
            "type": "iron_deposit",
            "x": 54,
            "z": 46,
            "team": "neutral",
            "iron": 900
        },
        {
            "type": "goblin_worker",
            "x": 16,
            "z": 47,
            "team": "player",
            "tag": "worker_a"
        },
        {
            "type": "goblin_worker",
            "x": 18,
            "z": 48,
            "team": "player",
            "tag": "worker_b"
        },
        {
            "type": "goblin_worker",
            "x": 20,
            "z": 49,
            "team": "player",
            "tag": "worker_c"
        },
        {
            "type": "orc_warrior",
            "x": 24,
            "z": 46,
            "team": "player",
            "tag": "rukhar"
        },
        {
            "type": "orc_warrior",
            "x": 26,
            "z": 47,
            "team": "player"
        },
        {
            "type": "orc_archer",
            "x": 22,
            "z": 49,
            "team": "player"
        },
        {
            "type": "orc_archer",
            "x": 28,
            "z": 49,
            "team": "player"
        },
        {
            "type": "rocks_large",
            "x": 1.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 6.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 11.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 16.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 21.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 26.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 37.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 42.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 47.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 52.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 57.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 62.5,
            "z": 30,
            "team": "neutral"
        },
        {
            "type": "gate",
            "x": 32,
            "z": 30,
            "team": "enemy",
            "tag": "outer_gate"
        },
        {
            "type": "rocks_large",
            "x": 1.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 6.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 11.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 16.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 21.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 26.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 37.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 42.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 47.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 52.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 57.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 62.5,
            "z": 16,
            "team": "neutral"
        },
        {
            "type": "gate",
            "x": 32,
            "z": 16,
            "team": "enemy",
            "tag": "inner_gate"
        },
        {
            "type": "ironhide_ogre",
            "x": 29,
            "z": 46,
            "team": "player"
        },
        {
            "type": "iron_deposit",
            "x": 32,
            "z": 40,
            "team": "neutral",
            "iron": 1200
        },
        {
            "type": "orc_warrior",
            "x": 32,
            "z": 36,
            "team": "enemy",
            "tag": "mine_guard",
            "hpMultiplier": 1.5
        },
        {
            "type": "orc_archer",
            "x": 37,
            "z": 37,
            "team": "enemy"
        },
        {
            "type": "clan_fortress",
            "x": 16,
            "z": 22,
            "team": "neutral",
            "tag": "forward_base",
            "productionEnabled": false
        },
        {
            "type": "enemy_outpost",
            "x": 46,
            "z": 7,
            "team": "enemy",
            "tag": "enemy_fortress"
        },
        {
            "type": "watchtower",
            "x": 43,
            "z": 22,
            "team": "enemy"
        },
        {
            "type": "orc_archer",
            "x": 34,
            "z": 9,
            "team": "enemy"
        },
        {
            "type": "dead_tree",
            "x": 54,
            "z": 37,
            "team": "neutral"
        }
    ],
    "objectives": [
        {
            "id": "secure",
            "text": "campaign.obj.mine"
        },
        {
            "id": "counter",
            "text": "campaign.obj.counter",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "counter_captain"
            }
        },
        {
            "id": "outer",
            "text": "campaign.obj.gate",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "outer_gate"
            }
        },
        {
            "id": "forward",
            "text": "campaign.obj.forward",
            "hidden": true
        },
        {
            "id": "inner",
            "text": "campaign.obj.inner_gate",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "inner_gate"
            }
        },
        {
            "id": "outpost",
            "text": "campaign.obj.stronghold",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "enemy_fortress"
            }
        },
        {
            "id": "ogres",
            "text": "campaign.obj.no_ogres_lost",
            "optional": true,
            "completeOnVictory": true
        },
        {
            "id": "swift",
            "text": "campaign.obj.swift",
            "optional": true,
            "completeOnVictory": {
                "type": "timeAtMost",
                "seconds": 1200
            }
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
                    "text": "m6.intro"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "m6.reply"
                }
            ]
        },
        {
            "id": "mine_clear",
            "when": {
                "type": "entityDestroyed",
                "tag": "mine_guard"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "secure"
                },
                {
                    "type": "addObjective",
                    "id": "counter"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "m6.counter"
                },
                {
                    "type": "spawnUnits",
                    "team": "enemy",
                    "attack": "player_foundry",
                    "units": [
                        {
                            "type": "orc_warrior",
                            "tag": "counter_captain",
                            "x": 47,
                            "z": 42,
                            "hpMultiplier": 2
                        },
                        {
                            "type": "orc_warrior",
                            "x": 49,
                            "z": 43
                        },
                        {
                            "type": "orc_archer",
                            "x": 51,
                            "z": 44
                        }
                    ]
                }
            ]
        },
        {
            "id": "counter_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "counter_captain"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "counter"
                },
                {
                    "type": "addObjective",
                    "id": "outer"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m6_traitors_gate_counter_down"
                }
            ]
        },
        {
            "id": "outer_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "outer_gate"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "outer"
                },
                {
                    "type": "addObjective",
                    "id": "forward"
                }
            ]
        },
        {
            "id": "forward_capture",
            "when": {
                "type": "unitEnteredRegion",
                "team": "player",
                "region": {
                    "x": 8,
                    "z": 17,
                    "w": 17,
                    "d": 12
                }
            },
            "actions": [
                {
                    "type": "setOwner",
                    "tag": "forward_base",
                    "team": "player"
                },
                {
                    "type": "enableProduction",
                    "tag": "forward_base"
                },
                {
                    "type": "completeObjective",
                    "id": "forward"
                },
                {
                    "type": "addObjective",
                    "id": "inner"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "m6.forward"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m6_traitors_gate_forward_capture"
                }
            ],
            "requires": [
                "outer"
            ]
        },
        {
            "id": "inner_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "inner_gate"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "inner"
                },
                {
                    "type": "addObjective",
                    "id": "outpost"
                }
            ]
        },
        {
            "id": "outpost_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "enemy_fortress"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "outpost"
                }
            ]
        },
        {
            "id": "ogre_lost",
            "when": {
                "type": "entityDestroyed",
                "entityType": "ironhide_ogre",
                "team": "player"
            },
            "actions": [
                {
                    "type": "failObjective",
                    "id": "ogres"
                }
            ]
        },
        {
            "id": "home_lost",
            "when": {
                "type": "entityDestroyed",
                "tag": "player_fortress"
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
        "victory": "m6.victory",
        "defeat": "campaign.defeat"
    }
}
