--------------------------------------------------------------------------------
-- Z-Recycler Configuration
-- Author: ZoniBoy00
-- Framework: QBox
--------------------------------------------------------------------------------

Config = {}

--------------------------------------------------------------------------------
-- General Settings
--------------------------------------------------------------------------------

Config.Debug = false
Config.Locale = GetConvar('qbx:locale', 'en')

--------------------------------------------------------------------------------
-- Recycler Locations
-- Define all recycling points across the map
--------------------------------------------------------------------------------

Config.Recyclers = {
    {
        coords = vec3(-611.2328, -1662.9669, 19.8992),
        heading = 152.11,
        prop = `bzzz_prop_recycler_a`, -- Recycler with animation and audio
        label = 'Rusty Recycling Center',
        blip = {
            enabled = true,
            sprite = 365,
            color = 44,
            scale = 0.7
        }
    },
    {
        coords = vec3(2355.1724, 3118.2239, 48.2087),
        heading = 167.05,
        prop = `bzzz_prop_recycler_a`,
        label = 'Industrial Waste Station',
        blip = {
            enabled = true,
            sprite = 365,
            color = 44,
            scale = 0.7
        }
    }
}

--------------------------------------------------------------------------------
-- Recyclable Items & Rewards
-- Define what can be recycled and what you get in return
--------------------------------------------------------------------------------

Config.RecyclableItems = {
    -- Basic Waste
    {
        item = 'plastic',
        label = 'Plastic Waste',
        minAmount = 3,
        maxAmount = 8,
        rewards = {
            {type = 'money', amount = {min = 15, max = 35}},
        }
    },
    {
        item = 'metalscrap',
        label = 'Metal Scrap',
        minAmount = 2,
        maxAmount = 6,
        rewards = {
            {type = 'item', item = 'steel', amount = {min = 2, max = 4}, chance = 60}
        }
    },
    {
        item = 'glass',
        label = 'Broken Glass',
        minAmount = 4,
        maxAmount = 10,
        rewards = {
            {type = 'money', amount = {min = 10, max = 25}},
        }
    },
    {
        item = 'rubber',
        label = 'Rubber Waste',
        minAmount = 3,
        maxAmount = 7,
        rewards = {
            {type = 'item', item = 'plastic', amount = {min = 1, max = 3}, chance = 50}
        }
    },
    {
        item = 'copper',
        label = 'Copper Wire',
        minAmount = 2,
        maxAmount = 5,
        rewards = {
            {type = 'item', item = 'wire', amount = {min = 2, max = 5}, chance = 70}
        }
    }
}

--------------------------------------------------------------------------------
-- Processing Settings
--------------------------------------------------------------------------------

Config.Processing = {
    duration = 8000, -- Time to process items (ms)
    animation = {
        dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
        clip = 'machinic_loop_mechandplayer'
    }
}

--------------------------------------------------------------------------------
-- Localization
--------------------------------------------------------------------------------

Config.Locales = {
    ['en'] = {
        -- UI Text
        menu_title = 'WASTE RECYCLER',
        menu_subtitle = 'SCRAP PROCESSING UNIT',
        select_item = 'SELECT WASTE MATERIAL',
        process_button = 'PROCESS WASTE',
        processing = 'Processing %s...',
        success = 'Recycled %dx %s',
        no_items = 'You have no recyclable items!',
        rewards_title = 'ESTIMATED REWARDS',
        no_selection = 'SELECT AN ITEM',
        no_selection_sub = 'Choose waste materials to process',
        amount_label = 'PROCESSING AMOUNT',
        available = 'Available: %d',
        range = 'Range: %d-%d',
        operational = 'OPERATIONAL',
        close_hint = 'CLOSE INTERFACE',
        warning_text = 'PROCESSING IS IRREVERSIBLE',
        
        -- Notifications
        blip_name = 'Recycling Center',
        target_label = 'Recycle Waste',
        cancelled = 'Recycling cancelled',
        invalid_amount = 'Invalid amount!',
        not_enough = 'You don\'t have enough items!'
    },
    ['fi'] = {
        -- UI Text
        menu_title = 'JÄTEASEMA',
        menu_subtitle = 'JÄTTEIDEN KÄSITTELYLAITOS',
        select_item = 'VALITSE JÄTEMATERIAALI',
        process_button = 'KIERRÄTÄ JÄTE',
        processing = 'Kierrätetään %s...',
        success = 'Kierrätetty %dx %s',
        no_items = 'Sinulla ei ole kierrätettäviä tavaroita!',
        rewards_title = 'ARVIOIDUT PALKKIOT',
        no_selection = 'VALITSE TAVARA',
        no_selection_sub = 'Valitse kierrätettävät jätteet',
        amount_label = 'KIERRÄTETTÄVÄ MÄÄRÄ',
        available = 'Saatavilla: %d',
        range = 'Alue: %d-%d',
        operational = 'TOIMINNASSA',
        close_hint = 'SULJE KÄYTTÖLIITTYMÄ',
        warning_text = 'KIERRÄTYS ON PERUUTTAMATON',
        
        -- Notifications
        blip_name = 'Kierrätyskeskus',
        target_label = 'Kierrätä jätteitä',
        cancelled = 'Kierrätys peruutettu',
        invalid_amount = 'Virheellinen määrä!',
        not_enough = 'Sinulla ei ole tarpeeksi tavaroita!'
    }
}
