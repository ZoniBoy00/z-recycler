# z-recycler 🔄

A rusty-themed waste recycling system for **QBox Framework**. Turn your scrap and waste materials into valuable resources using industrial recycling stations across Los Santos.

![Version](https://img.shields.io/badge/version-1.0.0-blue.svg)
![Framework](https://img.shields.io/badge/framework-QBox-orange.svg)

## ✨ Features

- **Rusty Industrial UI**: Custom-designed compact interface with authentic rust and metal textures
- **Ox Inventory Images**: Item cards display actual inventory images for easy recognition
- **Multiple Recycling Locations**: Strategic placement across the map for easy access
- **Ox Target Integration**: Simple interaction with recycling machines
- **Dynamic Rewards**: Randomized item rewards for each recyclable material
- **Chance-based Bonuses**: Some items have special reward probabilities
- **Dynamic Processing Time**: Processing duration scales with amount (more items = longer time)
- **Scalable Processing**: Recycle multiple items at once
- **Full Localization**: Complete English and Finnish support
- **Immersive Animations**: Realistic processing animations
- **Custom Props**: Uses the bzzz_recycler asset pack with animated models

## 📋 Dependencies

- [qbx_core](https://github.com/Qbox-Project/qbx_core)
- [ox_lib](https://github.com/overextended/ox_lib)
- [ox_target](https://github.com/overextended/ox_target)
- [ox_inventory](https://github.com/overextended/ox_inventory)
- [bzzz_recycler](https://bzzz.tebex.io/package/5372116) (Asset Pack)

## 🚀 Installation

1. **Download & Place**: Move the `z-recycler` folder into your `resources` directory.

2. **Asset Pack**: Ensure `bzzz_recycler` is installed in `resources`.

3. **Config**: Adjust recycling locations and rewards in `shared/config.lua`.

4. **Start**: Add `ensure z-recycler` to your `server.cfg`.

## 🎮 How to Use

1. **Find a Recycler**: Look for the recycling station blips on your map or discover them in-world.
2. **Interact**: Walk up to a recycling machine and use the ox_target prompt.
3. **Select Items**: Choose what waste materials you want to recycle from your inventory.
4. **Set Amount**: Use the + and - buttons to choose how many to process (affects duration).
5. **Process**: Hit the "PROCESS WASTE" button and wait for the animation to complete.
6. **Collect Rewards**: Receive valuable materials automatically!

## 💰 Recyclable Items

The system supports various waste materials:

- **Plastic Waste** - Basic recycling material
- **Metal Scrap** - Great chance for steel rewards
- **Broken Glass** - Basic material recycling
- **Rubber Waste** - Can yield processed plastic
- **Copper Wire** - Valuable, gives wire components

All items have randomized reward ranges and chance-based bonuses!

## ⏱️ Processing Time

Processing time is **dynamic** and scales with the amount:
- **Formula**: `Base Duration × Amount`
- **Default Base**: 8 seconds per item
- **Example**: 
  - 1 item = 8 seconds
  - 3 items = 24 seconds
  - 5 items = 40 seconds

This creates a risk/reward balance for bulk recycling.

## ⚙️ Configuration

### Adding New Recycler Locations

```lua
{
    coords = vec3(x, y, z),
    heading = 0.0,
    prop = `bzzz_prop_recycler_a`, -- Animated recycler
    label = 'Your Location Name',
    blip = {
        enabled = true,
        sprite = 365,
        color = 44,
        scale = 0.7
    }
}
```

### Available Recycler Props

- `bzzz_prop_recycler_a` - With animation and audio ✅ (recommended)
- `bzzz_prop_recycler_b` - Audio only
- `bzzz_prop_recycler_c` - Static (no effects)

### Adding New Recyclable Items

```lua
{
    item = 'item_name',
    label = 'Display Name',
    minAmount = 1,
    maxAmount = 10,
    rewards = {
        {type = 'item', item = 'reward_item', amount = {min = 1, max = 3}, chance = 50}
    }
}
```

### Processing Settings

```lua
Config.Processing = {
    duration = 8000, -- Base time per item (ms)
    animation = {
        dict = 'anim@amb@clubhouse@tutorial@bkr_tut_ig3@',
        clip = 'machinic_loop_mechandplayer'
    }
}
```

## 🎨 UI Features

The interface features a **rusty industrial aesthetic**:
- Compact design (65vw × 38vw) matching z-crafting
- Rusty orange and brown color palette
- Metal texture overlays
- Ox inventory item images
- Compact item cards (100px grid)
- Industrial fonts and iconography
- Pulsing status indicators
- Smooth animations and transitions
- Responsive reward preview

## 🔒 Security Features

- Server-side validation for all recycling actions
- Inventory checks before processing
- Amount range enforcement
- Cannot recycle items you don't have

## 🌍 Localization

Fully translated in:
- 🇬🇧 **English** - Complete UI and notifications
- 🇫🇮 **Finnish** - Complete UI and notifications

Add your own translations in `shared/config.lua` under `Config.Locales`.

## 🎯 Performance

- Optimized code structure
- Minimal resmon impact
- Efficient UI updates
- Smart prop management
- Clean code with proper sections

## 👨‍💻 Credits

- **Script**: ZoniBoy00
- **Asset Pack**: bzzz (bzzz_recycler)
- **Framework**: QBox Project

---

**License**: Free to use for QBox Framework servers.
