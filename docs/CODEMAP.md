# Dreambound: code map

Made by LibBound's `tools/codemap.py`; don't edit. Refresh: `python3 ../LibBound/tools/codemap.py`. Functions other files can call, with their line; names built at run time are not in it.

## Files (load order)

### Core.lua (49 lines)

Dreambound: the Druid addon of the Bound family, built on LibBound-1.0 (the shared core)

### Skin.lua (87 lines)

Dreambound's look, "Dream": the Emerald Dream, deep green-teal panels with a soft green edge, a drifting mist layer, leaves in the corners, a slow...

### Help.lua (14 lines)

Every plain-word explanation in one place (tooltips show them while "Explain things" is on)

### Buffs.lua (55 lines)

Self-buff cards (LibBound buff timers)

### Reagents.lua (73 lines)

One reagent card

- Reagents.lua:25 `ns.LowReagents()`
- Events: BAG_UPDATE_DELAYED, PLAYER_ENTERING_WORLD, PLAYER_REGEN_DISABLED, PLAYER_REGEN_ENABLED, SPELLS_CHANGED

### Travel.lua (27 lines)

The travel panel (LibBound) beside the game menu

- Travel.lua:17 `ns.TravelRows()`

### Cure.lua (16 lines)

Cure (LibBound Cleanse.lua): group members carrying a debuff you can remove, one click each (Remove Curse on a click and Cure Poison on a...

### Procs.lua (21 lines)

Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game)

### Dots.lua (19 lines)

Your DoTs and Faerie Fire on your target, with the time left drawn by the game (LibBound DotWatch)

### Stats.lua (17 lines)

The stats a druid gears for, per spec, for the panel beside the character sheet (LibBound Stats). tree: the talent tree in the game's order; the...

### Options.lua (56 lines)

Dreambound's option pages; LibBound adds Extras and Skin, and builds the window

- Options pages: Buffs (:7), Reagents (:21), Travel (:30)

## Slash commands

- `/dream`, `/dreambound`, with LibBound's sub-commands (its own code map).

## Saved settings (DreamboundDB)

Defaults: giftLow, giftReagent, rgPoint, seedLow, seeds, skin, travel, wfPoint, wrPoint.

More are made in a loop: Core.lua:38.

## LibBound parts used

- Core.lua: `LibBound.NewAddon`, `ns.ApplyPoint`, `ns.BestRank`, `ns.InCombat`, `ns.IsSecret`, `ns.MEDIA`, `ns.MakeMovable`, `ns.SpellName`, `ns.db`, `ns.disabled`, `ns.modules`, `ns.optionPages`, `ns.unlocked`
- Skin.lua: `LibBound.FONTS`, `LibBound.InstallSkin`, `LibBound.STOCK_TEX`
- Card.lua: `ns.MakeCard`
- Options.lua: `LibBound.InstallOptions`
- Minimap.lua: `LibBound.InstallMinimap`
- Travel.lua: `LibBound.InstallTravel`
- BuffKey.lua: `ns.groupBuffs`
- ComboBar.lua: `LibBound.InstallComboBar`
- PowerBar.lua: `LibBound.InstallPowerBar`
- Cleanse.lua: `LibBound.InstallCleanse`, `ns.CleansePage`
- ProcWatch.lua: `LibBound.InstallProcWatch`
- DotWatch.lua: `LibBound.InstallDotWatch`
- Stats.lua: `ns.StatPresets`
- BuffTimer.lua: `LibBound.InstallBuffTimers`, `ns.MakeBuffTimer`, `ns.UpdateBuffTimers`
