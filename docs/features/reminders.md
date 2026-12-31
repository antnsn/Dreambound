---
title: Reminders
parent: Features
nav_order: 15
description: Per buff, when its reminder may show (always, only in a group, not in a raid) and how early it warns.
---

# Reminders

Some buffs you only care about in a group, others not in a raid, where someone else gives them. The page **Reminders** in `/dream` has one row per reminder that says when it may show.

## Show when

| Choice | Alone | In a party | In a raid |
| --- | --- | --- | --- |
| Always (default) | Yes | Yes | Yes |
| Only in a group | No | Yes | Yes |
| Hide in raid | Yes | Yes | No |

The rows: **Mark of the Wild**, **Thorns**, **Well-Rested**, **Well Fed**, **Camp Benefits**.

While a reminder may not show, it is quiet: no card, no warning, and the [buff key](buff-key.html) doesn't cast it, in a fight neither. It comes back the moment you join or leave a group, or the party becomes a raid.

Mark of the Wild on **Hide in raid** also stops the buff key from giving it to the raid.

## Warn with time left

Below the rows: a slider for Mark of the Wild and Thorns: how long before it runs out the warning and the countdown card come. 0.5 (30 seconds) to 5 minutes, in half minutes; the default is 2 min. Click the number to type one. For no warning at all, turn off **Show** for that buff.

## Good to know

**I joined a raid in the middle of a fight and the buff key still casts the buff.**
The game locks the key's button in a fight. The new choice counts from the next one.
