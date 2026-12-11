-- Your DoTs and Faerie Fire on your target, with the time left drawn by the game (LibBound DotWatch).
-- Spell IDs and durations are Classic values, placeholders until checked in game (bead); every known
-- rank is also found by name in your spellbook. Faerie Fire and its feral form: one at a time, one slot.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallDotWatch(ns, {
	{ key = "moonfire", name = "Moonfire", icon = 136096, duration = 12,
		ids = { 8921, 8924, 8925, 8926, 8927, 8928, 8929, 9833, 9834, 9835 } },
	{ key = "swarm", name = "Insect Swarm", icon = 136045, duration = 12, talent = 5570,
		ids = { 5570, 24974, 24975, 24976, 24977 } },
	{ key = "rake", name = "Rake", icon = 132122, duration = 9, ids = { 1822, 1823, 1824, 9904 } },
	{ key = "rip", name = "Rip", icon = 132152, duration = 12, ids = { 1079, 9492, 9493, 9752, 9894, 9896 } },
	{ key = "ff", group = "faerie", groupName = "Faerie Fire", name = "Faerie Fire", icon = 136033, duration = 40,
		ids = { 770, 778, 9749, 9907 } },
	{ key = "fff", group = "faerie", name = "Faerie Fire (Feral)", icon = 136033, duration = 40, talent = 16857,
		ids = { 16857, 17390, 17391, 17392 } },
})
