# HolyZomboid

A Project Zomboid (Build 42) mod that adds HOLY drink powder and the HOLY shaker as lootable items.

> **Commissioned work for creator [derHauge](https://www.twitch.tv/derhauge), with explicit permission by HOLY.** The HOLY name, logo and graphics remain HOLY's property. See [NOTICE.md](NOTICE.md).

## Features

- **Holy Shaker**: a 0.5 L shaker that can be filled with water from taps, lakes and dispensers.
- **Three Holy powders**, one tin holds 10 servings each:
  - **Iced Tea** (Apple x Green Tea): a mood drink. It lowers stress and unhappiness noticeably.
  - **Energy** (Raspberry Raptor): fights fatigue, stronger than a cup of coffee.
  - **Hydration** (White Peach): quenches thirst much better than plain water.
- **Mix recipes**: one per flavour. Each turns a shaker of water plus one serving of powder into a full shaker of that drink. They work in the dark and come with their own shake sound.
- Translations: English and German.

## Where to find it

| Item | Locations |
|---|---|
| Holy powders (all three flavours) | Kitchens, cafés, supermarkets (Gigamart, grocery, general store), convenience/corner stores, Zippee Market, gas stations and their storage rooms, movie rental, theatre snack counter |
| Holy Shaker | Gyms, pools, changing rooms, sports stores, kitchen and houseware shelves, supermarkets, convenience stores, gas stations and their storage rooms, movie rental |

The loot tables are defined in [`42/media/lua/server/Items/EndstationHolyDrinks_Distributions.lua`](42/media/lua/server/Items/EndstationHolyDrinks_Distributions.lua).

## Manual installation

The mod will be available on the Steam Workshop soon. Until then:

Copy the repository folder into your Project Zomboid mods folder (`~/Zomboid/mods/`). Then enable **HOLY Drinks** in the mod list.

## Brand notice

This mod is a commissioned work for creator [derHauge](https://www.twitch.tv/derhauge), with explicit permission by HOLY. All HOLY brand assets (name, logo, textures, models, poster) belong to HOLY and are used with permission. You may not reuse them outside this mod.

The shake sound (`HolyShake.ogg`) was made by the mod author and is free to use. Details are in [NOTICE.md](NOTICE.md).
