<!-- summary (CurseForge "Summary" field, at most 256 characters):
Druid helper for WoW: Forever: one-click cards when Mark of the Wild or Thorns is missing or ending, a Clearcasting alert, reagent and Rebirth seed warnings, combo points in Cat Form, a rage bar in Bear Form, and Moonglade and forms beside the Escape menu.
-->

# Dreambound

**The druid helper for World of Warcraft: Forever: your buffs and reagents, explained.**

Dreambound keeps your druid buffs up and your reagents stocked: a card when Mark of the Wild or Thorns is missing or running out, Clearcasting shown in combat, and a warning before your Gift of the Wild reagents or Rebirth seeds run out.

**Full guide:** https://antnsn.github.io/Dreambound/

## Buffs
- **Mark of the Wild** and **Thorns**: a card when one is missing or about to run out. Click it to cast.
- **Gift of the Wild** counts as Mark of the Wild, so you don't overwrite it.

## Reagents
- Says when your **Wild Berries or Wild Thornroot** (for Gift of the Wild) run low.
- Says when the **seed for your best Rebirth rank** (Maple, Stranglethorn, Ashwood, Hornbeam or Ironwood) runs low.

## Cure
- A **grid of your group** that lights up when someone has Curse or Poison you can remove: click for Remove Curse, right-click for Cure Poison. Works in combat.
- A key for each that casts on whoever is under your mouse, in any raid frame too.

## Combo points
- **In Cat Form, five claws**, one lit for each combo point on your target. Shown while you have points or are in combat.
- **A flash at 5**: time for a finisher.
- Move and resize it like the cards.

## Rage bar
- **In Bear Form, your rage in a bar of its own**, with the number on it and a glow at full rage.
- **Horizontal or vertical**, movable and resizable like the cards.
- **Painted or flat**: painted in the Dream skin, plain in Blizzard and Flat (20 thick, with a glow at the fill's end), or pick Painted or Flat whatever the skin.

## Travel
- **Press Escape**: beside the game menu you get Teleport: Moonglade, Travel Form, Aquatic Form and your Hearthstone.

## Also in it
- **DoT timers** (DoTs page): your DoTs and Faerie Fire on the target as bars, drawn by the game so they keep running in dungeons, and every mob you DoT in a frame of its own with a timer per DoT, your target framed.
- **Dismiss a card**: right-click it, and it stays away until the problem is fixed.
- **Riding or in town**: buff cards can wait while you're mounted or in a city or inn (Skin page, off by default).
- **Show when** (Reminders page): per buff reminder, always, only in a group, or not in a raid. How early it warns has a slider too.
- **Clearcasting (Omen of Clarity)**: a painted seeing-orb while your next damage or healing spell or offensive ability is free, in combat too. Procs page, sound optional.
- **Buff key** (Extras page): out of combat, each press casts the next thing a card asks for, then Mark of the Wild on the next group member in range who is missing it. In combat it casts Mark of the Wild and Thorns on you, one per press (not in a form).
- **Well Rested and Well Fed**: a countdown before they run out, with a sound if you like.
- **Camp Benefits**: a countdown before the campfire buff runs out, and which ticked camp features it lacks.
- **Stats** (Stats page): the stats your spec gears for in a panel beside the character sheet, hit shown as `5.0% / 8%` against the cap. Tick the rows you want, or turn it off.
- **Carrot on a Stick** (Extras page, off by default): worn while you ride, in the trinket slot you pick; your own trinket goes back on when you get off. Not in instances, and never in combat.
- **Explained**: hover over a card or button for a plain-word explanation of what it does and why (can be turned off).
- **Your layout**: every frame can be moved, snapped to a grid and scaled (`/dream unlock`).
- **Three skins**: the druid look (Emerald Dream), Blizzard and Flat.
- Loads on druids only.

## Commands
- `/dream`: open the options
- `/dream help`: list every command
- `/dream unlock`: show every frame so you can drag it into place
- `/dream lock`: lock the frames again
- `/dream reset`: put every frame back where it started
- `/dream grid [size]`: snap to a grid while moving, or set its size
- `/dream minimap`: show or hide the minimap button
- `/dream explain`: turn the plain-word explanations in tooltips on or off

## Ideas and contributions
- **Missing something?** New features are added on request: leave a comment here.
- **Feel free to contribute**: the code is on GitHub, https://github.com/antnsn/Dreambound (issues and pull requests welcome).
- **Want a Bound addon for another class?** The shared core, LibBound, has a guide and API reference: https://antnsn.github.io/LibBound/

## The Bound family
Dreambound is one of the Bound addons, one per class, built on the same core: Lightbound (paladin), Chronobound (mage), Stormbound (shaman), Packbound (hunter), Spiritbound (priest), Felbound (warlock), Dreambound (druid), Ragebound (warrior) and Shadowbound (rogue). They look like their class but work the same way, so if you know one, you know them all.

## Changelog
<!-- changelog:start -->
### 0.4.0

- **Buff key in combat.** In a fight the key did nothing. Now each press casts Mark of the Wild and Thorns on you, one per press. The card goes away when the cast lands. From LibBound 97.
- **Show when, per reminder** (new **Reminders** page): **Always** (default), **Only in a group** (party or raid) or **Hide in raid**. While it says no there is no card, no warning, and the buff key skips it. For Mark of the Wild, Thorns, Well-Rested, Well Fed and Camp Benefits. From LibBound 98.
- **Warn with time left** (**Reminders** page): a slider for Mark of the Wild and Thorns, 0.5 (30 seconds) to 5 minutes. It was fixed at 2 min, which is still the default. From LibBound 98.
- **Fix: the Cure frame as a list, in a fight.** Its rows tried to change their clicks in a fight, which Forever blocks. They now leave that alone until the fight is over. From LibBound 100.

### 0.3.0

- **The bear's rage bar in the Blizzard and Flat skins: inside its box, wider, with a glow.** The line at the fill's end no longer sticks out of the bar. The bar is 20 thick instead of 14, so "100" fits on it upright, in a new red (#BC4733), and the fill ends in a bright edge with a soft glow. The glow at full rage is a bright edge inside the bar. The painted bar is as it was. From LibBound 95.
- **Stats beside the character sheet** (new **Stats** page): a panel on the right of the character sheet with the stats your spec gears for (Balance, Cat, Bear and Restoration each have their own). It picks the spec from your talent points; on the page you can pick another, and tick any row on or off. Hit reads `5.0% / 8%`: what you have and the cap, green once you reach it (the caps are settings). The first switch on the page, or `/dream stats`, turns the whole panel off. From LibBound 94.
- **Your DoTs and Faerie Fire on the target, with timers** (**DoTs** page): a bar per debuff. The game draws the timers, so they keep running in dungeon fights where addons can't read the target's debuffs. A debuff you haven't put on shows dim; the last 3 seconds pulse. From LibBound 81-82.
- **Every mob you DoT, in a frame of its own.** Like DoTimer: a block per mob with a timer per DoT, your target framed, and a mob's raid mark and "focus" next to its name. Where Forever hides which mob is which (dungeons), it follows mobs by their nameplates: turn on enemy nameplates (V). `/dream dots` says for each DoT cast whether it was listed and why. Move it with the other frames; turn it off on the **DoTs** page. From LibBound 92-93.
- **A right-click doesn't minimize the DoT frames** unless you turn on **Can be minimized** on the **DoTs** page (off by default). From LibBound 93.
- **A tidier DoTs page.** The switch per debuff sits two to a row, only for debuffs you know. From LibBound 93.
- **Options pages fit.** The Camp page's Enchanted Lute switch fits on one line, and the Rage bar page's note is no longer cut off. From LibBound 93.

### 0.2.0

- **The cure frame's background and border can be turned off** (option **Background and border**). The class outlines are thicker and the cells sit further apart. From LibBound 76.
- **Class colours in the grid.** Each cell has an outline in the player's class colour, as in Decursive; yours is thicker. From LibBound 75.
- **A click removes the debuff from the player you click.** It used to land on you. From LibBound 74.
- **Players out of range are clearer.** Their cell is nearly gone, and out of combat a click on it does nothing (in combat the game doesn't let addons change that). From LibBound 74.
- **Grid rows line up.** The rows no longer step down like a staircase. From LibBound 73.
- **Grid ordered like Decursive.** In a raid your own group comes first, then the next groups; cells sit a little further apart. From LibBound 72.
- **The grid's box grows with it.** When people join in combat, the new rows stay inside the box. From LibBound 71.
- **Debuffs show in battlegrounds.** There the game hides debuffs from addons even out of combat; the frame used to see nobody and hide itself. Now the grid stays up and shows them. From LibBound 70.
- **The grid fits a raid.** Cells per row widens in a big group so the grid stays at most five rows high: a 40-player battleground is four rows of ten, not fourteen rows of three. From LibBound 69.
- `/dream cleanse` prints what the frame sees (spells, each cell's unit and click, every debuff in the group) and saves it, for bug reports. From LibBound 68.
- **No reminders while you're dead.** Cards stay hidden while you're dead or running back as a spirit, and come back once you're alive. From LibBound 67.

### 0.1.7

- **Options look clearer.** A choice with a few short values shows them side by side, a longer list opens as a dropdown. Sliders show their range, and a click on the number lets you type one. **Reset positions** asks for a second click. From LibBound 63-64.
- **Cards that need a click stand out; timers are quieter.** From LibBound 63.
- The minimap button no longer takes the place of EllesmereUI's minimap button collector. From LibBound 65.

### 0.1.6

- **Right-click a card to dismiss it** until it is fixed: it stays away through a fight or a ride, and comes back the next time it is needed. A right-click never casts. From LibBound 62.
- Omen of Clarity is called what it is on Forever: a passive ability learned at level 20, not a talent (Procs page text and the guide).

### 0.1.5

- **Painted Clearcasting shows in game now**: Forever blocked part of its setup (a script hook on the game's aura button), so the game's own icon showed instead. From LibBound.
- The **combo points** frame has its own position now: it shared one with the Camp Benefits card, so moving one moved both. Its place resets once.
- **/dream procs** prints what the proc watches set up, for bug reports. From LibBound.

### 0.1.4

- Option descriptions that wrap to a third line no longer run into the switch below. From LibBound.
- **Clearcasting** shows without checking for the Omen of Clarity talent first: the talent's spell ID on Forever may differ from Classic's, which hid the frame. The game only shows it while you have Clearcasting.
- Shorter Clearcasting description on the Procs page.

### 0.1.3

- **Omen of Clarity is passive on Forever**: the card asking you to cast it and keep it up is gone (it showed "Missing" for every druid with the talent). Its **Clearcasting** proc stays on the Procs page, now with the right text: your next damage or healing spell or offensive ability is free; Wrath and spells that cost nothing don't use it up.

### 0.1.2

- **Hide buff cards while mounted** and **in cities and inns** (Skin page, General; both off by default): the buff cards and their warnings wait until you get off or leave town. From LibBound.

### 0.1.1

- **Rage bar look**: pick **Painted** or **Flat** for the rage bar whatever the skin (**Look** on the Rage bar page). From LibBound.
- **Clearcasting (Omen of Clarity)** (new **Procs** page): a painted seeing-orb while your next spell or ability is free, in combat too (drawn by the game). Or the plain icon with its time left; a sound if you like.
- Also from 0.1.1 beta 1 below: **Unlock frames** in the options window steps the window aside while you drag.

### 0.1.1 beta 1

- **Unlock frames** in the options window steps the window aside so you can drag the frames; locking them brings it back. From LibBound.

### 0.1.0

- **The Cure frame stays out of the way**: it only shows in combat, or when someone has a debuff you can remove (not in town while nobody needs it). Untick **Only in combat or when someone needs it** on the Cure page to keep it up.
- **Camp Benefits** (Forever's campfire buff, new **Camp** page): a warning before it runs out, and a chat line naming the camp features you ticked that the campfire lacks (Camp Chair, First Aid Kit, Mana Well, ...). From LibBound, the same in every Bound addon.
- **Cure**: a grid of your group (or a list) that shows who has Curse or Poison you can remove. Click a cell for Remove Curse, right-click for Cure Poison. Each has a key that casts on whoever is under your mouse, in combat too. Set it up on the new Cure page; `/dream ignore <debuff>` hides one you don't want to see. The same frame as Lightbound's Cleanse.

### 0.1.0 beta 5

- **Buff key: the right rank for lower-level players**: someone more than 10 levels below a rank gets the best Mark of the Wild they can take (a level 22 gets rank 2).
- **Carrot on a Stick** (Extras page, off by default): put it on when you mount, in the trinket slot you pick, and your own trinket back when you get off. Not in instances; in combat it waits until the fight is over. From LibBound, the same as in Lightbound.
- The Extras page is tidier: the Well-Rested and Well Fed switches sit in one row each.

### 0.1.0 beta 4

- Built on the latest LibBound, the shared core of the Bound addons, with its small fixes. Published on CurseForge straight from GitHub now.

### 0.1.0 beta 3

- **Rage bar** in Bear Form: Marius' painted bar with the stone and bear claws, the number on it, a glow at full rage. Horizontal or vertical, movable and resizable; settings on the new Rage bar page.
- In the Blizzard and Flat skins the rage bar and the combo points take a plain look.

### 0.1.0 beta 2

- **Combo point bar** in Cat Form: five claws, one lit with a warm glow for each combo point on your target, shown while you have points or are in combat, a few flashes when you reach 5. Movable and resizable; settings on the new Combo points page.

### 0.1.0 beta 1

- First test build: Mark of the Wild, Thorns and Omen of Clarity cards (click to cast), Gift of the Wild reagent and Rebirth seed warnings, Teleport: Moonglade, Travel Form and Aquatic Form beside the Escape menu, the buff key (Mark of the Wild on your group), Well-Rested and Well Fed, explanations, movable frames, Dream, Blizzard and Flat skins. Built on LibBound-1.0.
<!-- changelog:end -->
