-- The stats a druid gears for, per spec, for the panel beside the character sheet (LibBound Stats).
-- tree: the talent tree in the game's order; the tree with the most points picks the preset, the
-- Stats options page can pick another and tick rows on or off. Row ids: lib.STAT_ROWS in LibBound.
local _, ns = ...
if ns.disabled then return end

-- Feral is one tree for two jobs: Bear while you are in Bear Form (it runs on rage), else Cat
local function InBearForm()
	local t = UnitPowerType("player")
	return not ns.IsSecret(t) and t == 1
end
ns.StatPresets({
	{ key = "balance", name = "Balance", tree = 1, rows = { "sp", "spellhit", "scrit", "int" } },
	{ key = "bear", name = "Bear", tree = 2, when = InBearForm, rows = { "def", "dodge", "armor", "sta" } },
	{ key = "cat", name = "Cat", tree = 2, default = true, rows = { "agi", "str", "ap", "crit" } }, -- before any talent point
	{ key = "resto", name = "Restoration", tree = 3, rows = { "heal", "spi", "int", "scrit" } },
})
