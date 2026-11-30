-- Procs shown while you have them, in combat too (LibBound ProcWatch: drawn by the game).
-- Clearcasting (Omen of Clarity, a passive talent): your next damage or healing spell or offensive
-- ability costs no mana, rage or energy. Wrath and spells that cost nothing don't use it up.
local _, ns = ...
if ns.disabled then return end
local Bound = LibStub("LibBound-1.0")

Bound.InstallProcWatch(ns, {
	{ key = "clearcasting", spell = 16870, talent = 16864, name = "Clearcasting (Omen of Clarity)",
		icon = "Interface\\Icons\\Spell_Shadow_ManaBurn",
		explain = "With the Omen of Clarity talent, your spells and attacks can give Clearcasting: your next damage or healing spell or offensive ability costs no mana, rage or energy. Wrath and spells that cost nothing don't use it up. The icon shows while you have it, with its time left.",
		point = { "CENTER", "UIParent", "CENTER", 0, -120 },
		-- the maintainer's painting with its life laid on top (tools/react_art): plays while you have it
		art = {
			size = 64, still = ns.MEDIA .. "Clearcasting",
			loop = { file = ns.MEDIA .. "ClearcastingLoop", cols = 16, rows = 8, frames = 96, duration = 4 },
			explain = "A painted seeing-orb, its shine flaring while you have Clearcasting. Untick for the game's icon with its time left.",
		} },
})
