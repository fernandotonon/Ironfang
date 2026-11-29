// Authored campaign mission: declarative objectives, geometry and story beats.
.pragma library

var mission = {
    "id": "m7_broken_crown",
    "format": 1,
    "kind": "campaign",
    "title": "mission.m7.title",
    "description": "mission.m7.tagline",
    "briefing": {
        "intro": "m7.brief",
        "illustration": "assets/runtime/illustrations/m7_broken_crown-v1.jpg"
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
        "iron": 600
    },
    "enemy": {
        "producer": "supply_west",
        "backupProducers": [
            "supply_east"
        ],
        "target": "player_fortress",
        "waves": {
            "firstWaveDelay": 100,
            "waveInterval": 110,
            "waveBaseSize": 3,
            "waveMaxSize": 8,
            "passiveIncomePerSecond": 2.0,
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
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 6.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 11.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 16.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 21.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 26.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 37.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 42.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 47.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 52.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 57.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 62.5,
            "z": 40,
            "team": "neutral"
        },
        {
            "type": "gate",
            "x": 32,
            "z": 40,
            "team": "enemy",
            "tag": "outer_gate"
        },
        {
            "type": "rocks_large",
            "x": 1.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 6.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 11.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 16.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 21.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 26.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 37.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 42.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 47.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 52.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 57.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "rocks_large",
            "x": 62.5,
            "z": 20,
            "team": "neutral"
        },
        {
            "type": "gate",
            "x": 32,
            "z": 20,
            "team": "enemy",
            "tag": "inner_gate"
        },
        {
            "type": "ironhide_ogre",
            "x": 30,
            "z": 48,
            "team": "player",
            "tag": "matriarch",
            "nameKey": "speaker.matriarch"
        },
        {
            "type": "orc_warrior",
            "x": 20,
            "z": 46,
            "team": "player"
        },
        {
            "type": "enemy_outpost",
            "x": 12,
            "z": 29,
            "team": "enemy",
            "tag": "supply_west"
        },
        {
            "type": "enemy_outpost",
            "x": 52,
            "z": 29,
            "team": "enemy",
            "tag": "supply_east"
        },
        {
            "type": "watchtower",
            "x": 23,
            "z": 29,
            "team": "enemy",
            "tag": "tower_a"
        },
        {
            "type": "watchtower",
            "x": 41,
            "z": 29,
            "team": "enemy",
            "tag": "tower_b"
        },
        {
            "type": "enemy_fortress",
            "x": 32,
            "z": 7,
            "team": "enemy",
            "tag": "enemy_fortress"
        },
        {
            "type": "orc_warrior",
            "x": 32,
            "z": 14,
            "team": "enemy",
            "tag": "varkul",
            "nameKey": "speaker.bloodmaw",
            "hpMultiplier": 5,
            "damageMultiplier": 1.4,
            "visualScale": 1.2
        },
        {
            "type": "orc_archer",
            "x": 26,
            "z": 12,
            "team": "enemy"
        },
        {
            "type": "orc_archer",
            "x": 38,
            "z": 12,
            "team": "enemy"
        },
        {
            "type": "orc_warrior",
            "x": 17,
            "z": 32,
            "team": "enemy"
        },
        {
            "type": "orc_warrior",
            "x": 48,
            "z": 32,
            "team": "enemy"
        },
        {
            "type": "iron_deposit",
            "x": 32,
            "z": 31,
            "team": "neutral",
            "iron": 1200
        },
        {
            "type": "iron_crown",
            "x": 42,
            "z": 8,
            "team": "neutral",
            "tag": "crown"
        }
    ],
    "objectives": [
        {
            "id": "outer",
            "text": "campaign.obj.gate",
            "progress": {
                "type": "entityHp",
                "tag": "outer_gate"
            }
        },
        {
            "id": "supplies",
            "text": "campaign.obj.supplies",
            "hidden": false,
            "target": 2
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
            "id": "commander",
            "text": "campaign.obj.commander",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "varkul"
            }
        },
        {
            "id": "fortress",
            "text": "campaign.obj.fortress",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "enemy_fortress"
            }
        },
        {
            "id": "towers",
            "text": "campaign.obj.towers",
            "optional": true,
            "target": 2
        },
        {
            "id": "losses",
            "text": "campaign.obj.few_losses",
            "optional": true,
            "completeOnVictory": {
                "type": "unitsLostAtMost",
                "n": 8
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
                    "text": "m7.intro"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.bloodmaw",
                    "text": "m7.taunt"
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
                    "id": "supplies"
                }
            ]
        },
        {
            "id": "supplies_down",
            "when": {
                "type": "objectiveCompleted",
                "id": "supplies"
            },
            "actions": [
                {
                    "type": "addObjective",
                    "id": "inner"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.foreman",
                    "text": "m7.supplies"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m7_broken_crown_supplies_down"
                }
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
                    "id": "commander"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.bloodmaw",
                    "text": "m7.last_word"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m7_broken_crown_inner_down"
                }
            ]
        },
        {
            "id": "commander_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "varkul"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "commander"
                },
                {
                    "type": "addObjective",
                    "id": "fortress"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.matriarch",
                    "text": "m7.reply"
                }
            ]
        },
        {
            "id": "fortress_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "enemy_fortress"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "fortress"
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
        },
        {
            "id": "supply_west",
            "when": {
                "type": "entityDestroyed",
                "tag": "supply_west"
            },
            "actions": [
                {
                    "type": "progressObjective",
                    "id": "supplies",
                    "delta": 1
                }
            ]
        },
        {
            "id": "supply_east",
            "when": {
                "type": "entityDestroyed",
                "tag": "supply_east"
            },
            "actions": [
                {
                    "type": "progressObjective",
                    "id": "supplies",
                    "delta": 1
                }
            ]
        },
        {
            "id": "tower_a",
            "when": {
                "type": "entityDestroyed",
                "tag": "tower_a"
            },
            "actions": [
                {
                    "type": "progressObjective",
                    "id": "towers",
                    "delta": 1
                }
            ]
        },
        {
            "id": "tower_b",
            "when": {
                "type": "entityDestroyed",
                "tag": "tower_b"
            },
            "actions": [
                {
                    "type": "progressObjective",
                    "id": "towers",
                    "delta": 1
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
        "victory": "m7.victory",
        "defeat": "campaign.defeat"
    }
}
