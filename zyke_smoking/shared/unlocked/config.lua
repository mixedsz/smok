-- It is recommended that you use zyke_status for the best experience when using effects (Free)
-- https://github.com/ZykeWasTaken/zyke_status

Config = Config or {}

Config.Settings = {
    debug = false,
    hud = true, -- Master switch to toggle hud, more info: https://docs.zykeresources.com/paid-resources/smoking/config#hud
    language = "en",
    maxInhale = 3.0, -- 0.1-3.0
    cancelBenefitsOnMaxHit = true, -- Cancel effects such as gaining health and armor if you hit the max
    firstTimeUseDiscalimer = true, -- First time you use one of the smokeables, you will get a pop-up with insutrctions, it will then be saved and not pop up again
    disableSmokingWhenArmed = true, -- Stops you from being able to inhale if you have a weapon out
    disableAttackingWhenSmoking = true, -- Completely blocks shooting / punching / aiming when you are inhaling
    automaticSmoking = false, -- If enabled, players can tap the smoke button and perform a full inhale, does not restrict you from holding like normal, disable to force holding to inhale
    removePackWhenEmpty = true, -- If enabled, it will remove your cigarette pack if it becomes empty
    notificationOnCigaretteUnpack = true, -- Gives you a notification that you grabbed a cigarette from a pack
    lighter = {
        item = {"lighter", "lighter2"}, -- Will use first item as default, and refer back to if prop / sound etc does not exist for another lighter
        enableFluidUse = true, -- If fluid metadata should be changed & checked when lighting, note that your item has to be unique (not stackable)
        fluidPerUse = 0.4, -- Fluid to use per lighter use, if fluid use is enabled
        particle = {dict = "core", name = "ent_brk_sparking_wires_sp", duration = 600},
        attempts = {min = 1, max = 3}, -- Random amount of attempts to light the lighter
    },
    keys = {
        -- These are the defaults
        -- They are keymapped and can be changed in the game settings
        ["hit"] = "E",
        ["switchPlacement"] = "H",
        ["cancel"] = "X",
        ["transferItem"] = "J",
    },
    passiveSmoke = {
        joint = 0.03,
        cigarette = 0.03,
        cigar = 0.05,
    },
    exhaleSmoke = {
        joint = 0.17,
        cigarette = 0.15,
        cigar = 0.18,
        bong = 0.3,
        vape = 0.25,
    },
    decay = {
        -- When cigarattes are lit, there is a decay once a second
        joint = 0.1,
        cigarette = 0.1,
        cigar = 0.2,
    },
    useMultiplier = {
        -- There is a base use amount of 1.0 per second of inhale
        -- In here, you can adjust the amount of use per hit
        -- Note that the effects and such are affected by this, as you are using more or less per hit
        -- Example, setting a value to 0.5 will double the amount of hits you can take, and the effects will be halved during each hit
        -- A value of 1.0 will result in 100 seconds of use

        joint = 1.4,
        cigarette = 1.6,
        cigar = 1.3,
        bong = 1.0,
        vape = 0.4,
    },
    propPosition = {
        ["hand"] = {
            ["p_amb_joint_01"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ng_proc_cigarette01a"] = {
                bone = 64097,
                offset = {x = 0.02, y = 0.02, z = -0.008},
                rotation = {x = 100.0, y = 0.0, z = 100.0},
            },
            ["prop_cigar_03"] = {
                bone = 64097,
                offset = {x = 0.02, y = -0.07, z = -0.008},
                rotation = {x = 100.0, y = 0.0, z = 100.0},
            },
            ["dc_bluntunlit"] = {
                bone = 64097,
                offset = {x = -0.02, y = -0.01, z = -0.008},
                rotation = {x = 150.0, y = 10.0, z = 120.0},
            },
            ["ba_prop_battle_vape_01"] = {
                bone = 18905,
                offset = {x = 0.135, y = 0.04, z = 0.0},
                rotation = {x = 150.0, y = -35.0, z = -20.0},
            },
            ["prop_bong_01"] = {
                bone = 18905,
                offset = {x = 0.13, y = -0.23, z = 0.07},
                rotation = {x = 100.0, y = 190.0, z = 180.0},
            },

            --DCC WEEDROLL
            ["ak47_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
        ["dc_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["dc_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ak47_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ak47_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ak47_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applefritter_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applefritter_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applefritter_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applefritter_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applegelato_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applegelato_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applegelato_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["applegelato_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["appleruntz_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["appleruntz_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["appleruntz_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["appleruntz_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["backpack_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["backpack_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["backpack_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["backpack_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bananakush_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bananakush_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bananakush_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bananakush_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["biscotti_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["biscotti_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["biscotti_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["biscotti_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blackice_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blackice_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blackice_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blackice_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blueberrycruff_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blueberrycruff_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blueberrycruff_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["blueberrycruff_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluedream_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluedream_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluedream_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluedream_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluedream_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluetomyz_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluetomyz_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluetomyz_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluetomyz_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluezlushie_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluezlushie_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluezlushie_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bluezlushie_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bomptonberries_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bomptonberries_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bomptonberries_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bomptonberries_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bubbakush_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bubbakush_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bubbakush_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["bubbakush_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cakemix_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cakemix_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cakemix_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cakemix_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cerealmilk_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cerealmilk_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cerealmilk_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cerealmilk_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cheetahpiss_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cheetahpiss_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cheetahpiss_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cheetahpiss_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherryfritter_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherryfritter_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherryfritter_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherryfritter_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherrygumbo_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherrygumbo_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherrygumbo_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["cherrygumbo_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["collinsave_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["collinsave_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["collinsave_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["collinsave_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["dankdough_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["dankdough_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["dankdough_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["dankdough_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ether_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ether_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ether_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ether_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["finechina_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["finechina_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["finechina_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["finechina_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["fishscale_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["fishscale_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["fishscale_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["fishscale_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["flowerpower_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["flowerpower_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["flowerpower_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["flowerpower_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["frosties_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["frosties_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["frosties_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["frosties_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["garypayton_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["garypayton_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["garypayton_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["garypayton_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelato_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelato_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelato_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelato_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelatti_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelatti_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelatti_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gelatti_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["georgiapie_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["georgiapie_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["georgiapie_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["georgiapie_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["girlscout_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["girlscout_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["girlscout_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["girlscout_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gmocookies_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gmocookies_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gmocookies_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gmocookies_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gorillaglue_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gorillaglue_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gorillaglue_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gorillaglue_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gumbo_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gumbo_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gumbo_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gumbo_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gushmints_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gushmints_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gushmints_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["gushmints_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["icecreamcake_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["icecreamcake_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["icecreamcake_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["icecreamcake_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["jefe_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["jefe_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["jefe_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["jefe_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["khalifakush_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["khalifakush_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["khalifakush_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["khalifakush_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["laconfidential_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["laconfidential_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["laconfidential_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["laconfidential_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemonchello_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemonchello_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemonchello_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemonchello_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemoncherry_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemoncherry_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemoncherry_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["lemoncherry_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["londonpoundcake_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["londonpoundcake_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["londonpoundcake_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["londonpoundcake_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marathon_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marathon_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marathon_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marathon_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marshmallowog_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marshmallowog_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marshmallowog_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["marshmallowog_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["mochi_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["mochi_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["mochi_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["mochi_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["moonrock_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["moonrock_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["moonrock_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["moonrock_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["naterobinson_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["naterobinson_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["naterobinson_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["naterobinson_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["northernlights_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["northernlights_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["northernlights_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["northernlights_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ogkush_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ogkush_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ogkush_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ogkush_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["oreoz_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["oreoz_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["oreoz_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["oreoz_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pineappleexpress_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pineappleexpress_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pineappleexpress_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pineappleexpress_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pircklypear_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pircklypear_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pircklypear_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["pircklypear_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["purplehaze_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["purplehaze_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["purplehaze_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["purplehaze_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["runtzog_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["runtzog_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["runtzog_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["runtzog_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["snowman_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["snowman_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["snowman_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["snowman_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["sourdiesel_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["sourdiesel_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["sourdiesel_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["sourdiesel_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["tahoeog_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["tahoeog_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["tahoeog_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["tahoeog_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["trainwreck_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["trainwreck_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["trainwreck_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["trainwreck_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitecherrygelato_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitecherrygelato_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitecherrygelato_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitecherrygelato_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whiteruntz_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whiteruntz_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whiteruntz_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whiteruntz_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitewidow_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitewidow_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitewidow_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["whitewidow_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ygog_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ygog_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ygog_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["ygog_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zazitos_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zazitos_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zazitos_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zazitos_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zushi_backwood"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zushi_joint"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zushi_blunt"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
            ["zushi_grabba"] = {
                bone = 64016,
                offset = {x = 0.065, y = -0.01, z = 0.0},
                rotation = {x = 0.0, y = 300.0, z = 50.0},
            },
        },
        ["mouth"] = {
            ["p_amb_joint_01"] = {
                bone = 47419,
                offset = {x = 0.015, y = -0.009, z = 0.003},
                rotation = {x = 55.0, y = 0.0, z = 80.0},
            },
            ["ng_proc_cigarette01a"] = {
                bone = 47419,
                offset = {x = 0.015, y = -0.009, z = 0.003},
                rotation = {x = 55.0, y = 0.0, z = 80.0},
            },
            ["prop_cigar_03"] = {
                bone = 47419,
                offset = {x = -0.01, y = -0.1, z = 0.008},
                rotation = {x = 55.0, y = 0.0, z = 80.0},
            },
            ["dc_bluntunlit"] = {
                bone = 47419,
                offset = {x = -0.01, y = -0.04, z = 0.030},
                rotation = {x = 10.0, y = -140.0, z = 20.0},
            },

            --DCC Weed Roll
                        --DCC WEEDROLL
                        ["ak47_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                            ["dc_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                         ["dc_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ak47_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ak47_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ak47_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applefritter_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applefritter_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applefritter_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applefritter_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applegelato_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applegelato_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applegelato_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["applegelato_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["appleruntz_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["appleruntz_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["appleruntz_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["appleruntz_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["backpack_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["backpack_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["backpack_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["backpack_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bananakush_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bananakush_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bananakush_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bananakush_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["biscotti_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["biscotti_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["biscotti_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["biscotti_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blackice_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blackice_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blackice_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blackice_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blueberrycruff_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blueberrycruff_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blueberrycruff_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["blueberrycruff_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluedream_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluedream_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluedream_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluedream_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluedream_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluetomyz_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluetomyz_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluetomyz_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluetomyz_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluezlushie_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluezlushie_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluezlushie_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bluezlushie_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bomptonberries_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bomptonberries_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bomptonberries_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bomptonberries_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bubbakush_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bubbakush_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bubbakush_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["bubbakush_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cakemix_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cakemix_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cakemix_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cakemix_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cerealmilk_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cerealmilk_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cerealmilk_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cerealmilk_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cheetahpiss_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cheetahpiss_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cheetahpiss_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cheetahpiss_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherryfritter_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherryfritter_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherryfritter_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherryfritter_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherrygumbo_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherrygumbo_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherrygumbo_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["cherrygumbo_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["collinsave_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["collinsave_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["collinsave_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["collinsave_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["dankdough_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["dankdough_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["dankdough_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["dankdough_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ether_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ether_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ether_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ether_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["finechina_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["finechina_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["finechina_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["finechina_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["fishscale_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["fishscale_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["fishscale_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["fishscale_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["flowerpower_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["flowerpower_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["flowerpower_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["flowerpower_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["frosties_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["frosties_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["frosties_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["frosties_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["garypayton_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["garypayton_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["garypayton_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["garypayton_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelato_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelato_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelato_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelato_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelatti_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelatti_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelatti_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gelatti_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["georgiapie_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["georgiapie_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["georgiapie_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["georgiapie_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["girlscout_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["girlscout_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["girlscout_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["girlscout_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gmocookies_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gmocookies_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gmocookies_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gmocookies_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gorillaglue_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gorillaglue_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gorillaglue_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gorillaglue_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gumbo_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gumbo_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gumbo_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gumbo_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gushmints_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gushmints_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gushmints_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["gushmints_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["icecreamcake_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["icecreamcake_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["icecreamcake_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["icecreamcake_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["jefe_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["jefe_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["jefe_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["jefe_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["khalifakush_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["khalifakush_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["khalifakush_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["khalifakush_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["laconfidential_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["laconfidential_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["laconfidential_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["laconfidential_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemonchello_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemonchello_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemonchello_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemonchello_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemoncherry_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemoncherry_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemoncherry_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["lemoncherry_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["londonpoundcake_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["londonpoundcake_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["londonpoundcake_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["londonpoundcake_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marathon_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marathon_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marathon_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marathon_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marshmallowog_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marshmallowog_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marshmallowog_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["marshmallowog_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["mochi_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["mochi_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["mochi_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["mochi_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["moonrock_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["moonrock_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["moonrock_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["moonrock_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["naterobinson_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["naterobinson_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["naterobinson_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["naterobinson_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["northernlights_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["northernlights_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["northernlights_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["northernlights_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ogkush_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ogkush_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ogkush_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ogkush_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["oreoz_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["oreoz_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["oreoz_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["oreoz_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pineappleexpress_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pineappleexpress_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pineappleexpress_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pineappleexpress_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pircklypear_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pircklypear_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pircklypear_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["pircklypear_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["purplehaze_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["purplehaze_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["purplehaze_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["purplehaze_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["runtzog_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["runtzog_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["runtzog_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["runtzog_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["snowman_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["snowman_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["snowman_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["snowman_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["sourdiesel_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["sourdiesel_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["sourdiesel_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["sourdiesel_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["tahoeog_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["tahoeog_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["tahoeog_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["tahoeog_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["trainwreck_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["trainwreck_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["trainwreck_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["trainwreck_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitecherrygelato_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitecherrygelato_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitecherrygelato_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitecherrygelato_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whiteruntz_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whiteruntz_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whiteruntz_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whiteruntz_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitewidow_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitewidow_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitewidow_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["whitewidow_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ygog_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ygog_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ygog_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["ygog_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zazitos_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zazitos_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zazitos_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zazitos_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zushi_backwood"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zushi_joint"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zushi_blunt"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    },
                                    ["zushi_grabba"] = {
                            bone = 64016,
                            offset = {x = 0.0, y = -0.03, z = -0.02},
                            rotation = {x = -50.0, y = 50.0, z = -50.0},
                                    }
        }
    },
    particles = {
        dict = "core",
        name = "exp_grd_bzgas_smoke",
        offsets = {
            ["p_amb_joint_01"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ng_proc_cigarette01a"] = {x = -0.07, y = 0.0, z = 0.0},
            ["prop_cigar_03"] = {x = -0.01, y = 0.0, z = 0.0},
            ["dc_bluntunlit"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ak47_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["dc_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["dc_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ak47_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ak47_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ak47_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applefritter_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applefritter_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applefritter_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applefritter_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applegelato_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applegelato_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applegelato_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["applegelato_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["appleruntz_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["appleruntz_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["appleruntz_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["appleruntz_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["backpack_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["backpack_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["backpack_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["backpack_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bananakush_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bananakush_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bananakush_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bananakush_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["biscotti_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["biscotti_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["biscotti_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["biscotti_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blackice_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blackice_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blackice_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blackice_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blueberrycruff_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blueberrycruff_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blueberrycruff_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["blueberrycruff_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluedream_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluedream_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluedream_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluedream_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluedream_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluetomyz_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluetomyz_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluetomyz_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluetomyz_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluezlushie_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluezlushie_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluezlushie_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bluezlushie_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bomptonberries_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bomptonberries_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bomptonberries_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bomptonberries_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bubbakush_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bubbakush_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bubbakush_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["bubbakush_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cakemix_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cakemix_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cakemix_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cakemix_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cerealmilk_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cerealmilk_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cerealmilk_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cerealmilk_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cheetahpiss_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cheetahpiss_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cheetahpiss_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cheetahpiss_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherryfritter_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherryfritter_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherryfritter_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherryfritter_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherrygumbo_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherrygumbo_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherrygumbo_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["cherrygumbo_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["collinsave_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["collinsave_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["collinsave_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["collinsave_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["dankdough_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["dankdough_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["dankdough_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["dankdough_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ether_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ether_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ether_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ether_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["finechina_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["finechina_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["finechina_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["finechina_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["fishscale_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["fishscale_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["fishscale_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["fishscale_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["flowerpower_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["flowerpower_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["flowerpower_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["flowerpower_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["frosties_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["frosties_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["frosties_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["frosties_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["garypayton_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["garypayton_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["garypayton_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["garypayton_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelato_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelato_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelato_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelato_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelatti_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelatti_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelatti_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gelatti_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["georgiapie_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["georgiapie_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["georgiapie_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["georgiapie_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["girlscout_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["girlscout_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["girlscout_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["girlscout_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gmocookies_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gmocookies_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gmocookies_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gmocookies_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gorillaglue_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gorillaglue_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gorillaglue_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gorillaglue_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gumbo_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gumbo_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gumbo_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gumbo_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gushmints_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gushmints_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gushmints_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["gushmints_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["icecreamcake_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["icecreamcake_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["icecreamcake_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["icecreamcake_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["jefe_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["jefe_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["jefe_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["jefe_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["khalifakush_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["khalifakush_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["khalifakush_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["khalifakush_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["laconfidential_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["laconfidential_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["laconfidential_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["laconfidential_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemonchello_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemonchello_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemonchello_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemonchello_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemoncherry_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemoncherry_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemoncherry_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["lemoncherry_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["londonpoundcake_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["londonpoundcake_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["londonpoundcake_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["londonpoundcake_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marathon_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marathon_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marathon_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marathon_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marshmallowog_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marshmallowog_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marshmallowog_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["marshmallowog_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["mochi_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["mochi_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["mochi_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["mochi_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["moonrock_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["moonrock_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["moonrock_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["moonrock_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["naterobinson_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["naterobinson_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["naterobinson_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["naterobinson_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["northernlights_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["northernlights_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["northernlights_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["northernlights_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ogkush_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ogkush_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ogkush_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ogkush_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["oreoz_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["oreoz_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["oreoz_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["oreoz_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pineappleexpress_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pineappleexpress_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pineappleexpress_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pineappleexpress_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pircklypear_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pircklypear_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pircklypear_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["pircklypear_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["purplehaze_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["purplehaze_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["purplehaze_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["purplehaze_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["runtzog_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["runtzog_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["runtzog_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["runtzog_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["snowman_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["snowman_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["snowman_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["snowman_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["sourdiesel_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["sourdiesel_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["sourdiesel_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["sourdiesel_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["tahoeog_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["tahoeog_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["tahoeog_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["tahoeog_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["trainwreck_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["trainwreck_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["trainwreck_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["trainwreck_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitecherrygelato_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitecherrygelato_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitecherrygelato_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitecherrygelato_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whiteruntz_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whiteruntz_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whiteruntz_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whiteruntz_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitewidow_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitewidow_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitewidow_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["whitewidow_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ygog_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ygog_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ygog_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["ygog_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zazitos_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zazitos_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zazitos_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zazitos_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zushi_backwood"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zushi_joint"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zushi_blunt"] = {x = -0.11, y = 0.0, z = 0.0},
            ["zushi_grabba"] = {x = -0.11, y = 0.0, z = 0.0},
            ["prop_bong_01"] = {x = 0.06, y = 0.0, z = 0.1}, -- Lighter effect only
        }
    },
    effects = {
        maxDuration = 600, -- Seconds
        minAmount = 100.0, -- Minimum amount to use to start feeling the effect
        multiplier = 7.5, -- Multiplier of the amount you used, if you used an entire cigarette, you will gain 500 seconds of duration (unles you hit the max duration)
        decay = 1.0, -- Every 5 seconds you are not high, this set amount will be removed
    },
    -- Extra settings for vapes
    vapeExtras = {
        batteryItem = "vape_battery",
        batteryDrain = 0.12, -- Drain per second when inhaling
        items = {
            ["vape_flavour_capsule"] = {
                effects = {
                    health = 15.0,
                    armor = 80.0,
                    stamina = 2500.0, -- Has to be quite a high value since you lose stamina fast, with quick and good timings, you can constantly run with a little over 3000 stamina gain.
                    screenEffect = "BeastLaunch02",
                    walkEffect = "move_m@drunk@a", -- Set to nil or empty string to disable
                    clientFunc = function(value, capsule, metadata)
                        -- print("Total amount has been removed:", value)
                        -- print("Used capsule", capsule)

                        -- print("Raw data received:", json.encode(metadata))
                    end,
                    serverFunc = function(playerId, value, capsule, metadata)
                        -- print("Server function triggered by", playerId)
                        -- print("Total amount has been removed:", value)
                        -- print("Used capsule", capsule)

                        -- print("Raw data received:", json.encode(metadata))
                    end
                }
            }
        }
    },
    bongExtras = {
        waterItem = "bong_water",
        waterDrain = 0.5, -- Drain per second when inhaling
        items = {
            ["weed_nugget"] = {
                effects = {
                    health = 50.0,
                    armor = 25.0,
                    screenEffect = "BikerFilter",
                    clientFunc = function(value, item)
                        -- print("Total amount has been removed:", value)
                        -- print("Used item", item)
                    end,
                    serverFunc = function(playerId, value, item)
                        -- print("Server function triggered by", playerId)
                        -- print("Total amount has been removed:", value)
                        -- print("Used item", item)
                    end
                }
            }
        }
    },
    sound = {
        ["exhale"] = {
            name = "exhale.wav",
            volume = 0.2,
            distance = 2.0,
        },
        ["inhale"] = {
            name = "inhale.wav",
            volume = 0.05,
            distance = 2.0,
        },
        ["inhale_bong"] = {
            name = "inhale_bong.wav",
            volume = 0.15,
            distance = 3.5,
        },
        ["inhale_vape"] = {
            name = "inhale_vape.wav",
            volume = 0.25,
            distance = 3.0,
        },
        ["lighter"] = {
            name = "lighter.wav",
            volume = 0.1,
            distance = 1.5,
        },
        -- Play other custom lighter sounds by name reference here, and add the sound in zyke_sounds
        -- ["lighter2"] = {
        --     name = "some_other_sound.wav",
        --     volume = 0.1,
        --     distance = 1.5,
        -- },
        ["cough"] = {
            name = "cough.wav",
            volume = 0.2,
            distance = 5.0,
        },
        ["vape_beep"] = {
            name = "vape_beep.mp3",
            volume = 0.01,
            distance = 5.0,
        }
    },
    packs = {
        -- Name of the pack
        ["cigarette_pack"] = {
            itemToGive = "cigarette", -- Item you get when you use the pack
            amount = 20, -- Total amount of cigarettes in the pack, will set this amount on inventory update and there is no amount metadata
        },
        -- Feel free to add more types of packs below
    },
    -- Styling & positioning of indicators
    itemDataIndicators = {
        color = "var(--red)", -- Color of the progress & icon
        animation = {
            ["finished"] = {
                opacity = 1,
                bottom = "0.5rem",
            },
            ["exit"] = {
                opacity = 0,
                bottom = "-2rem",
            }
        },
        -- Styling applied to the container for the indicators
        style = {
            transform = "translateX(calc(-50% - 17rem))", -- To the left of the inhale indicator
        }
    },
}

Config.Cigarettes = {
    ["joint"] = {
        type = "joint",
        prop = "p_amb_joint_01",
        effects = {
            health = 50.0, -- Total gained, will be divided during hits
            armor = 25.0,
            screenEffect = "NG_filmic09",
            walkEffect = "move_m@drunk@verydrunk", -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["biscotti_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["biscotti_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["cigarette"] = {
        type = "cigarette",
        prop = "ng_proc_cigarette01a",
        effects = {
            health = 20.0,
            armor = 15.0,
        }
    },
    ["cigar"] = {
        type = "cigar",
        prop = "prop_cigar_03",
        effects = {
            health = 10.0,
            armor = 65.0,
        },
    },

    --DCC Weed Roll
    ["applefritter_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["appleruntz_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["ak47_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
        ["dc_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
        ["dc_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["ak47_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["applegelato_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["applegelato_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["appleruntz_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["backpack_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["backpack_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["bananakush_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["bananakush_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["blackice_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["blackice_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["blueberrycruff_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["blueberrycruff_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["bluedream_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["bluedream_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["bluetomyz_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["bluetomyz_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["bluezlushie_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["bluezlushie_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["bomptonberries_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["bomptonberries_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["bubbakush_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["bubbakush_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["cakemix_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["cakemix_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["calidream_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["calidream_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["cerealmilk_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["cerealmilk_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["cheetahpiss_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["cheetahpiss_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["cherryfritter_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["cherryfritter_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["collinsave_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["collinsave_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["dankdough_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["dankdough_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["ether_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["ether_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["finechina_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["finechina_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["fishscale_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["fishscale_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["flowerpower_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["flowerpower_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["froties_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["froties_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["garypayton_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["garypayton_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["gelato_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["gelato_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["gelatti_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["gelatti_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["georgiapie_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["georgiapie_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["girlscout_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["girlscout_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["gmocookies_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["gmocookies_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["gorillaglue_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["gorillaglue_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["gumbo_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["gumbo_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["gushmints_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["gushmints_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["icecreamcake_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["icecreamcake_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["jefe_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["jefe_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["khalifakush_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["khalifakush_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["laconfidential_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["laconfidential_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["lemoncherry_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["lemoncherry_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["lemonchello_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["lemonchello_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["londonpoundcake_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["londonpoundcake_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["marathon_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["marathon_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["marshmallowog_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["marshmallowog_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["mochi_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["mochi_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["moonrock_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["moonrock_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["naterobinson_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["naterobinson_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["northernlights_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["northernlights_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["ogkush_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["ogkush_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["oreoz_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["oreoz_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["pineappleexpress_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["pineappleexpress_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["pricklypear_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["pricklypear_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["purplehaze_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["purplehaze_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["runtzog_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["runtzog_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["snowman_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["snowman_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["sourdiesel_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["sourdiesel_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["tahoeog_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["tahoeog_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["trainwreck_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["trainwreck_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["whitecherrygelato_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["whitecherrygelato_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["whiteruntz_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["whiteruntz_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["whitewidow_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["whitewidow_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["ygog_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["ygog_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["zazitos_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["zazitos_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
    ["zushi_backwood"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0,
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil,
            clientFunc = function(value, item, metadata)
            end,
            serverFunc = function(playerId, value, item, metadata)
            end
        }
    },
    ["zushi_blunt"] = {
        type = "cigar",
        prop = "dc_bluntunlit",
        effects = {
            health = 20.0, -- Total gained, will be divided during hits
            armor = 10.0,
            screenEffect = "NG_filmic09",
            walkEffect = nil, -- Set to nil or empty string to disable
            clientFunc = function(value, item, metadata)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end,
            serverFunc = function(playerId, value, item, metadata)
                -- print("Server function triggered by", playerId)
                -- print("Total amount has been removed:", value)
                -- print("Used item", item)

                -- print("Raw data received:", json.encode(metadata))
            end
        }
    },
--GRABBAS
["ak47_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["applegelato_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["appleruntz_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["backpack_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bananakush_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["blackice_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["blueberrycruff_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bluedream_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bluetomyz_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bluezlushie_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bomptonberries_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bubbakush_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cakemix_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["calidream_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cerealmilk_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cheetahpiss_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cherryfritter_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["collinsave_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["dankdough_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["ether_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["finechina_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["fishscale_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["flowerpower_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["froties_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["garypayton_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gelato_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gelatti_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["georgiapie_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["girlscout_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gmocookies_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gorillaglue_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gumbo_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gushmints_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["icecreamcake_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["jefe_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["khalifakush_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["laconfidential_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["lemoncherry_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["lemonchello_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["londonpoundcake_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["marathon_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["marshmallowog_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["mochi_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["moonrock_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["naterobinson_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["northernlights_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["ogkush_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["oreoz_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["pineappleexpress_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["pricklypear_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["purplehaze_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["runtzog_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["snowman_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["sourdiesel_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["tahoeog_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["trainwreck_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["whitecherrygelato_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["whiteruntz_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["whitewidow_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["ygog_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["zazitos_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["zushi_grabba"] = {
    type = "cigar",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
--JOINTS
["ak47_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["applegelato_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["appleruntz_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["backpack_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bananakush_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["blackice_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["blueberrycruff_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bluedream_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bluetomyz_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bluezlushie_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bomptonberries_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["bubbakush_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cakemix_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["calidream_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cerealmilk_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cheetahpiss_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["cherryfritter_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["collinsave_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["dankdough_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["ether_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["finechina_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["fishscale_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["flowerpower_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["froties_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["garypayton_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gelato_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gelatti_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["georgiapie_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["girlscout_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gmocookies_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gorillaglue_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gumbo_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["gushmints_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["icecreamcake_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["jefe_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["khalifakush_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["laconfidential_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["lemoncherry_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["lemonchello_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["londonpoundcake_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["marathon_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["marshmallowog_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["mochi_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["moonrock_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["naterobinson_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["northernlights_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["ogkush_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["oreoz_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["pineappleexpress_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["pricklypear_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["purplehaze_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["runtzog_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["snowman_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["sourdiesel_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["tahoeog_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["trainwreck_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["whitecherrygelato_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["whiteruntz_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["whitewidow_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["ygog_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["zazitos_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
["zushi_joint"] = {
    type = "joint",
    prop = "dc_bluntunlit",
    effects = {
        health = 20.0, -- Total gained, will be divided during hits
        armor = 10.0,
        screenEffect = "NG_filmic09",
        walkEffect = nil, -- Set to nil or empty string to disable
        clientFunc = function(value, item, metadata)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end,
        serverFunc = function(playerId, value, item, metadata)
            -- print("Server function triggered by", playerId)
            -- print("Total amount has been removed:", value)
            -- print("Used item", item)

            -- print("Raw data received:", json.encode(metadata))
        end
    }
},
}

Config.Refillables = {
    ["bong"] = {
        type = "bong",
        prop = "prop_bong_01",
    },
    ["vape"] = {
        type = "vape",
        prop = "ba_prop_battle_vape_01",
    },
}

Config.LighterProps = {
    ["lighter"] = {
        model = "p_cs_lighter_01",

        ["hand"] = {
            ["bong"] = {
                bone = 64016,
                offset = {x = 0.01, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
            },
            ["cigarette"] = {
                bone = 18905,
                offset = {x = 0.135, y = 0.04, z = 0.0},
                rotation = {x = 150.0, y = -35.0, z = 200.0},
            },
            ["cigar"] = {
                bone = 18905,
                offset = {x = 0.135, y = 0.04, z = 0.0},
                rotation = {x = 150.0, y = -35.0, z = 200.0},
            },
            ["joint"] = {
                bone = 18905,
                offset = {x = 0.135, y = 0.04, z = 0.0},
                rotation = {x = 150.0, y = -35.0, z = 200.0},
            },
            ["dc_bluntunlit"] = {
                bone = 18905,
                offset = {x = 0.135, y = 0.04, z = 0.0},
                rotation = {x = 150.0, y = -35.0, z = 200.0},
            },

                        --DCC WEEDROLL
                        ["ak47_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ak47_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ak47_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ak47_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applefritter_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applefritter_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applefritter_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applefritter_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applegelato_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applegelato_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applegelato_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["applegelato_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["appleruntz_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["appleruntz_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["appleruntz_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["appleruntz_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["backpack_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["backpack_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["backpack_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["backpack_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bananakush_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bananakush_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bananakush_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bananakush_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["biscotti_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["biscotti_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["biscotti_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["biscotti_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blackice_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blackice_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blackice_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blackice_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blueberrycruff_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blueberrycruff_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blueberrycruff_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["blueberrycruff_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluedream_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluedream_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluedream_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluedream_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluedream_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluetomyz_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluetomyz_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluetomyz_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluetomyz_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluezlushie_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluezlushie_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluezlushie_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bluezlushie_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bomptonberries_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bomptonberries_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bomptonberries_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bomptonberries_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bubbakush_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bubbakush_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bubbakush_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["bubbakush_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cakemix_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cakemix_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cakemix_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cakemix_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cerealmilk_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cerealmilk_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cerealmilk_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cerealmilk_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cheetahpiss_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cheetahpiss_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cheetahpiss_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cheetahpiss_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherryfritter_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherryfritter_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherryfritter_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherryfritter_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherrygumbo_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherrygumbo_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherrygumbo_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["cherrygumbo_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["collinsave_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["collinsave_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["collinsave_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["collinsave_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["dankdough_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["dankdough_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["dankdough_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["dankdough_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ether_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ether_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ether_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ether_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["finechina_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["finechina_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["finechina_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["finechina_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["fishscale_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["fishscale_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["fishscale_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["fishscale_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["flowerpower_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["flowerpower_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["flowerpower_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["flowerpower_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["frosties_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["frosties_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["frosties_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["frosties_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["garypayton_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["garypayton_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["garypayton_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["garypayton_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelato_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelato_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelato_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelato_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelatti_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelatti_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelatti_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gelatti_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["georgiapie_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["georgiapie_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["georgiapie_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["georgiapie_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["girlscout_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["girlscout_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["girlscout_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["girlscout_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gmocookies_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gmocookies_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gmocookies_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gmocookies_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gorillaglue_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gorillaglue_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gorillaglue_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gorillaglue_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gumbo_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gumbo_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gumbo_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gumbo_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gushmints_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gushmints_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gushmints_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["gushmints_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["icecreamcake_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["icecreamcake_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["icecreamcake_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["icecreamcake_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["jefe_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["jefe_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["jefe_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["jefe_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["khalifakush_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["khalifakush_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["khalifakush_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["khalifakush_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["laconfidential_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["laconfidential_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["laconfidential_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["laconfidential_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemonchello_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemonchello_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemonchello_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemonchello_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemoncherry_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemoncherry_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemoncherry_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["lemoncherry_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["londonpoundcake_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["londonpoundcake_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["londonpoundcake_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["londonpoundcake_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marathon_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marathon_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marathon_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marathon_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marshmallowog_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marshmallowog_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marshmallowog_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["marshmallowog_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["mochi_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["mochi_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["mochi_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["mochi_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["moonrock_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["moonrock_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["moonrock_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["moonrock_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["naterobinson_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["naterobinson_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["naterobinson_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["naterobinson_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["northernlights_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["northernlights_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["northernlights_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["northernlights_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ogkush_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ogkush_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ogkush_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ogkush_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["oreoz_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["oreoz_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["oreoz_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["oreoz_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pineappleexpress_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pineappleexpress_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pineappleexpress_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pineappleexpress_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pircklypear_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pircklypear_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pircklypear_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["pircklypear_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["purplehaze_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["purplehaze_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["purplehaze_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["purplehaze_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["runtzog_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["runtzog_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["runtzog_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["runtzog_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["snowman_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["snowman_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["snowman_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["snowman_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["sourdiesel_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["sourdiesel_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["sourdiesel_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["sourdiesel_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["tahoeog_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["tahoeog_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["tahoeog_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["tahoeog_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["trainwreck_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["trainwreck_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["trainwreck_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["trainwreck_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitecherrygelato_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitecherrygelato_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitecherrygelato_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitecherrygelato_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whiteruntz_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whiteruntz_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whiteruntz_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whiteruntz_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitewidow_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitewidow_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitewidow_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["whitewidow_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ygog_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ygog_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ygog_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["ygog_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zazitos_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zazitos_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zazitos_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zazitos_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zushi_backwood"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zushi_joint"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zushi_blunt"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
                        ["zushi_grabba"] = {
                            bone = 18905,
                            offset = {x = 0.135, y = 0.04, z = 0.0},
                            rotation = {x = 150.0, y = -35.0, z = 200.0},
                        },
        },

        ["mouth"] = {
            ["cigarette"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
            },
            ["cigar"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
            },
            ["dc_bluntunlit"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
            },
            ["joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
            },
            --DCC Weed Roll
            ["ak47_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                ["dc_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                ["dc_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ak47_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ak47_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ak47_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applefritter_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applefritter_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applefritter_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applefritter_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applegelato_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applegelato_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applegelato_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["applegelato_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["appleruntz_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["appleruntz_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["appleruntz_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["appleruntz_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["backpack_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["backpack_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["backpack_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["backpack_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bananakush_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bananakush_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bananakush_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bananakush_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["biscotti_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["biscotti_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["biscotti_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["biscotti_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blackice_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blackice_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blackice_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blackice_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blueberrycruff_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blueberrycruff_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blueberrycruff_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["blueberrycruff_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluedream_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluedream_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluedream_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluedream_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluedream_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluetomyz_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluetomyz_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluetomyz_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluetomyz_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluezlushie_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluezlushie_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluezlushie_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bluezlushie_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bomptonberries_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bomptonberries_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bomptonberries_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bomptonberries_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bubbakush_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bubbakush_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bubbakush_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["bubbakush_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cakemix_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cakemix_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cakemix_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cakemix_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cerealmilk_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cerealmilk_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cerealmilk_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cerealmilk_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cheetahpiss_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cheetahpiss_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cheetahpiss_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cheetahpiss_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherryfritter_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherryfritter_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherryfritter_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherryfritter_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherrygumbo_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherrygumbo_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherrygumbo_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["cherrygumbo_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["collinsave_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["collinsave_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["collinsave_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["collinsave_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["dankdough_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["dankdough_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["dankdough_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["dankdough_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ether_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ether_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ether_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ether_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["finechina_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["finechina_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["finechina_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["finechina_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["fishscale_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["fishscale_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["fishscale_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["fishscale_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["flowerpower_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["flowerpower_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["flowerpower_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["flowerpower_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["frosties_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["frosties_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["frosties_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["frosties_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["garypayton_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["garypayton_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["garypayton_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["garypayton_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelato_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelato_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelato_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelato_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelatti_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelatti_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelatti_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gelatti_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["georgiapie_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["georgiapie_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["georgiapie_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["georgiapie_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["girlscout_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["girlscout_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["girlscout_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["girlscout_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gmocookies_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gmocookies_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gmocookies_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gmocookies_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gorillaglue_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gorillaglue_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gorillaglue_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gorillaglue_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gumbo_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gumbo_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gumbo_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gumbo_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gushmints_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gushmints_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gushmints_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["gushmints_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["icecreamcake_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["icecreamcake_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["icecreamcake_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["icecreamcake_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["jefe_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["jefe_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["jefe_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["jefe_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["khalifakush_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["khalifakush_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["khalifakush_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["khalifakush_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["laconfidential_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["laconfidential_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["laconfidential_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["laconfidential_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemonchello_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemonchello_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemonchello_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemonchello_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemoncherry_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemoncherry_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemoncherry_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["lemoncherry_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["londonpoundcake_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["londonpoundcake_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["londonpoundcake_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["londonpoundcake_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marathon_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marathon_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marathon_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marathon_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marshmallowog_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marshmallowog_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marshmallowog_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["marshmallowog_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["mochi_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["mochi_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["mochi_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["mochi_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["moonrock_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["moonrock_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["moonrock_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["moonrock_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["naterobinson_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["naterobinson_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["naterobinson_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["naterobinson_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["northernlights_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["northernlights_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["northernlights_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["northernlights_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ogkush_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ogkush_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ogkush_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ogkush_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["oreoz_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["oreoz_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["oreoz_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["oreoz_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pineappleexpress_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pineappleexpress_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pineappleexpress_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pineappleexpress_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pircklypear_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pircklypear_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pircklypear_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["pircklypear_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["purplehaze_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["purplehaze_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["purplehaze_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["purplehaze_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["runtzog_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["runtzog_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["runtzog_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["runtzog_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["snowman_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["snowman_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["snowman_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["snowman_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["sourdiesel_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["sourdiesel_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["sourdiesel_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["sourdiesel_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["tahoeog_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["tahoeog_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["tahoeog_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["tahoeog_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["trainwreck_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["trainwreck_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["trainwreck_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["trainwreck_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitecherrygelato_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitecherrygelato_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitecherrygelato_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitecherrygelato_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whiteruntz_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whiteruntz_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whiteruntz_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whiteruntz_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitewidow_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitewidow_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitewidow_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["whitewidow_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ygog_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ygog_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ygog_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["ygog_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zazitos_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zazitos_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zazitos_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zazitos_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zushi_backwood"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zushi_joint"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zushi_blunt"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        },
                        ["zushi_grabba"] = {
                bone = 64016,
                offset = {x = 0.0, y = -0.03, z = -0.02},
                rotation = {x = -50.0, y = 50.0, z = -50.0},
                        }
        }
    },
    -- Add other lighter props here
}