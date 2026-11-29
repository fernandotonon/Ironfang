// Authored campaign mission: declarative objectives, geometry and story beats.
.pragma library

var mission = {
    "id": "m5_hammerfall",
    "format": 1,
    "kind": "campaign",
    "title": "mission.m5.title",
    "description": "mission.m5.tagline",
    "briefing": {
        "intro": "m5.brief",
        "illustration": "assets/runtime/illustrations/m5_hammerfall-v1.jpg"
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
            "waveInterval": 120,
            "waveBaseSize": 2,
            "waveMaxSize": 5,
            "passiveIncomePerSecond": 1.3,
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
            "type": "prisoner_cage",
            "x": 16,
            "z": 39,
            "team": "neutral",
            "tag": "ogre_cage"
        },
        {
            "type": "ironhide_ogre",
            "x": 16,
            "z": 39,
            "team": "neutral",
            "tag": "matriarch",
            "nameKey": "speaker.matriarch"
        },
        {
            "type": "orc_warrior",
            "x": 18,
            "z": 35,
            "team": "enemy",
            "tag": "warden",
            "hpMultiplier": 1.5
        },
        {
            "type": "orc_archer",
            "x": 23,
            "z": 36,
            "team": "enemy"
        },
        {
            "type": "enemy_outpost",
            "x": 32,
            "z": 9,
            "team": "enemy",
            "tag": "enemy_fortress"
        },
        {
            "type": "watchtower",
            "x": 22,
            "z": 20,
            "team": "enemy",
            "tag": "tower_a"
        },
        {
            "type": "watchtower",
            "x": 42,
            "z": 20,
            "team": "enemy",
            "tag": "tower_b"
        },
        {
            "type": "orc_warrior",
            "x": 29,
            "z": 17,
            "team": "enemy"
        },
        {
            "type": "orc_archer",
            "x": 35,
            "z": 16,
            "team": "enemy"
        },
        {
            "type": "dead_tree",
            "x": 53,
            "z": 37,
            "team": "neutral"
        }
    ],
    "objectives": [
        {
            "id": "rescue",
            "text": "campaign.obj.free_brakka"
        },
        {
            "id": "gate",
            "text": "campaign.obj.gate",
            "hidden": true,
            "progress": {
                "type": "entityHp",
                "tag": "outer_gate"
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
            "id": "protect",
            "text": "campaign.obj.protect_brakka",
            "hidden": true,
            "completeOnVictory": true
        },
        {
            "id": "towers",
            "text": "campaign.obj.towers",
            "target": 2,
            "optional": true
        },
        {
            "id": "healthy",
            "text": "campaign.obj.brakka_health",
            "optional": true,
            "completeOnVictory": {
                "type": "entityHpAtLeast",
                "tag": "matriarch",
                "fraction": 0.5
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
                    "speaker": "speaker.foreman",
                    "text": "m5.intro"
                }
            ]
        },
        {
            "id": "rescue",
            "when": {
                "type": "entityDestroyed",
                "tag": "warden"
            },
            "actions": [
                {
                    "type": "removeObstacle",
                    "tag": "ogre_cage"
                },
                {
                    "type": "setOwner",
                    "tag": "matriarch",
                    "team": "player"
                },
                {
                    "type": "completeObjective",
                    "id": "rescue"
                },
                {
                    "type": "addObjective",
                    "id": "gate"
                },
                {
                    "type": "addObjective",
                    "id": "protect"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.matriarch",
                    "text": "m5.rescued"
                },
                {
                    "type": "showDialogue",
                    "speaker": "speaker.bloodmaw",
                    "text": "m5.taunt"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m5_hammerfall_rescue"
                }
            ]
        },
        {
            "id": "gate_down",
            "when": {
                "type": "entityDestroyed",
                "tag": "outer_gate"
            },
            "actions": [
                {
                    "type": "completeObjective",
                    "id": "gate"
                },
                {
                    "type": "addObjective",
                    "id": "outpost"
                },
                {
                    "type": "activateCheckpoint",
                    "id": "m5_hammerfall_gate_down"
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
            "id": "brakka_lost",
            "when": {
                "type": "entityDestroyed",
                "tag": "matriarch"
            },
            "actions": [
                {
                    "type": "failObjective",
                    "id": "protect"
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
        "victory": "m5.victory",
        "defeat": "campaign.defeat"
    }
}
