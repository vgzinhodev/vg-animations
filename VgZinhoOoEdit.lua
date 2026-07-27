--[[
 __      __   _______       _            ____               _____ _                 
 \ \    / /  |___  (_)     | |          / __ \             / ____| |                
  \ \  / /_ _   / / _ _ __ | |__   ___ | |  | | ___       | (___ | |_ ___  _ __ ___ 
   \ \/ / _` | / / | | '_ \| '_ \ / _ \| |  | |/ _ \       \___ \| __/ _ \| '__/ _ \
    \  / (_| |/ /__| | | | | | | | (_) | |__| | (_) |      ____) | || (_) | | |  __/
     \/ \__, /_____|_|_| |_|_| |_|\___/ \____/ \___/      |_____/ \__\___/|_|  \___|
         __/ |                                                                      
        |___/                                                                       

Caso tenha dúvidas consulte: 
Discord: https://discord.gg/NjeRXA475g
Documentação para este script: https://docs.vgzinhostore.com
]]

Cfg = {
    ["AnimR"] = {
        ---- TECLA, ANIM, NUMERO
        {"F6", "cancel", 10},
        {"X", "rendido", 1},
    },

    ["Ifp"] = {
        --[[
            Se vai usar animações customizadas coloque o nome do ifp aqui! 
        ]]
        "abdominal",
        "breakdance1",
        "breakdance2",
        "continencia",
        "flexao",
        "fortnite1",
        "fortnite2",
        "fortnite3",
        "newAnims",
        "render",
        "sex",
    },


    ["Animations"] = {
        --[[
            ["dancar"] = {
                {"DANCING", "dance_loop", -1, true, false, false},
            },

            No caso vc vai utilizar o comando /e dancar 1 ! E assim por diante
        ]]
        ["dancar"] = {
            {"DANCING", "dance_loop", -1, true, false, false},
            {"DANCING", "DAN_Down_A", -1, true, false, false},
            {"DANCING", "DAN_Left_A", -1, true, false, false},
            {"DANCING", "DAN_Right_A", -1, true, false, false},
            {"DANCING", "DAN_Up_A", -1, true, false, false},
            {"DANCING", "dnce_M_a", -1, true, false, false},
            {"DANCING", "dnce_M_b", -1, true, false, false},
            {"DANCING", "dnce_M_c", -1, true, false, false},
            {"DANCING", "dnce_M_d", -1, true, false, false},
            {"DANCING", "dnce_M_e", -1, true, false, false},
            {"fortnite1", "baile 1", -1, true, false, false},
            {"fortnite1", "baile 2", -1, true, false, false},
            {"fortnite1", "baile 3", -1, true, false, false},
            {"fortnite1", "baile 4", -1, true, false, false},
            {"fortnite1", "baile 5", -1, true, false, false},
            {"fortnite1", "baile 6", -1, true, false, false},
            {"fortnite2", "baile 7", -1, true, false, false},
            {"fortnite2", "baile 8", -1, true, false, false},
            {"fortnite3", "baile 9", -1, true, false, false},
            {"fortnite3", "baile 10", -1, true, false, false},
            {"fortnite3", "baile 11", -1, true, false, false},
            {"fortnite3", "baile 12", -1, true, false, false},
            {"fortnite3", "baile 13", -1, true, false, false},
            {"breakdance1", "break_D", -1, true, false, false},
            {"breakdance2", "FightA_1", -1, true, false, false},
            {"breakdance2", "FightA_2", -1, true, false, false},
            {"breakdance2", "FightA_3", -1, true, false, false},
            {"newAnims", "dance1", -1, true, false, false},
            {"newAnims", "dance2", -1, true, false, false},
            {"newAnims", "dance3", -1, true, false, false},
            {"newAnims", "dance4", -1, true, false, false},
            {"newAnims", "dance5", -1, true, false, false},
            {"newAnims", "dance6", -1, true, false, false},
            {"newAnims", "dance7", -1, true, false, false},
            {"newAnims", "dance8", -1, true, false, false},
        },

        ["fumar"] = {
            {"SMOKING", "M_smkstnd_loop", -1, true, false, false},
            {"LOWRIDER", "M_smkstnd_loop", -1, true, false, false},
            {"GANGS", "smkcig_prtl", -1, true, false, false},
        },

        ["sentar"] = {
            {"INT_HOUSE", "LOU_Loop", -1, true, false, false},
            {"INT_HOUSE", "LOU_In", -1, false, false, false},
            {"ped", "SEAT_idle", -1, true, false, false},
        },

        ["meditar"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [22] = {30, -60, -45},
                    [23] = {20, -60, 40},
                    [24] = {-220, 0, 0},
    
                    [32] = {-30, -60, 45},
                    [33] = {20, -60, -40},
                    [34] = {-220, 0, 0},        
                },
            }, }, 
        },

        ["santo"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [32] = {0, -60, 60},
                    [33] = {0, -60, 20},
                    [34] = {-100, 0, 0},
    
                    [22] = {0, -40, -60},
                    [23] = {0, -70, -30},    
                },
            }, }, 
        },

        ["pensar"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [5] = {0, 8, 0},
                    [32] = {0, -110, 25},
                    [33] = {0, -100, 0},
                    [22] = {60, -95, -30},
                    [23] = {8, -135, 8}
                },
            }, }, 
        },

        ["triste"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [5] = {0, 20, 0}
                },
            }, }, 
        },

        ["camera"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [22] = {0, -60, 0},
                    [23] = {80, -90, 80},
                    [24] = {80, 30, 0},
    
                    [32] = {0, -85, 10},
                    [33] = {-70, -100, -20},
                },
            }, }, 
        },

        ["bracos"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [32] = {0, -110, 25},
                    [33] = {0, -100, 0},
                    [34] = {-75, 0, -40},
                    [22] = {0, -90, -25},
                    [23] = {0, -100, 0},
                },
            }, }, 
        },

        ["radio"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [5] = {0, 0, -30},
                    [32] = {-30, -30, 50},
                    [33] = {0, -160, 0},
                    [34] = {-120, 0, 0}
                },
            }, }, 
        },

        ["rendido"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [22] = {0, -15, 60},
                    [32] = {0, -10, -60},
                    [23] = {80, -10, 120},
                    [33] = {-80, -10, -120},
                    [5] = {0, 8, 0}
                },
            }, }, 

            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [22] = {-30, -55, 30},
                    [23] = {10, -20, 60},
                    [24] = {120, 0, 0},
                    [25] = {0, 0, 0},
                    [26] = {0, 0, 0},
                    [32] = {-30, -55, -30},
                    [33] = {-10, -80, -30},
                    [34] = {-70, 0, 0},
                    [35] = {0, 0, 0},
                    [36] = {0, 0, 0},
                    [5] = {0, 8, 0}
                },
            }, }, 

            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [22] = {0, -15, 70},
                    [32] = {0, -10, -60},
                    [23] = {80, -10, 130},
                    [33] = {-80, -10, -130},
                    [5] = {0, -20, 0}
                },
            }, }, 
        },

        ["arma"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [32] = {0, -110, 25},
                    [33] = {0, -100, 0},
                    [34] = {-75, 0, -40},
                    [22] = {0, -90, -25},
                    [23] = {0, -100, 0},
                },
            }, }, 
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [5] = {0, 0, 0},
                    [22] = {80, 0, 0},
                    [23] = {0, -160, 0},
                    [32] = {0, 0, 70},
                    [33] = {0, -10, 20},
                    [34] = {-80, 0, 0},
                },
            }, }, 
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [22] = {0, -30, -35},
                    [23] = {20, -125, -10},
                    [24] = {90, 40, -10},
                    [32] = {-5, -70, 60},
                    [33] = {-70, -90, -5},
                },
            }, }, 
        },


        ["beber"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [32] = {30, -20, 60},
                    [33] = {0, -90, 0},
                    [34] = {-90, 0, 0},
                    [35] = {-10, 0, 0},
                },

                ["Object"] = {
                    Model = 2218,
                    Offset = {34, 0.07, 0.03, 0.05, 0, -180, 0},
                    Scale = 0.9,
                }
            }, }, 
        },

        ["prancheta"] = {
            { ["Custom"] = {
                ["BonesRotation"] = {
                    -- yaw, pitch, roll
                    [5] = {0, 5, 0},
                    [32] = {-10, -60, 20},
                    [33] = {-30, -80, 0},
    
                    [34] = {-120, 0, 0},
                    [35] = {-40, 30, -10},
                },

                ["Object"] = {
                    Model = 1933,
                    Offset = {35, 0.5, 0, 0.5, 0, 0, 0},
                }
            }, }, 
        },

        ["maleta"] = {
            { ["Custom"] = {
                ["Object"] = {
                    Model = 2218,
                    Offset = {34, 0.07, 0.03, 0.05, 0, -180, 0},
                    Scale = 0.9,
                }
            }, }, 
        },

    },
}