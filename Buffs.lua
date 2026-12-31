-- Self-buff cards (LibBound buff timers): Mark of the Wild and Thorns. Omen of Clarity is a passive
-- ability on Forever, learned at level 20 (nothing to cast or keep up): its Clearcasting is in Procs.lua.
-- Gift of the Wild on you counts as Mark of the Wild. Click a card to cast (out of combat).
-- Nothing shows while the spell isn't learned.
local _, ns = ...
if ns.disabled then return end
local D = ns.DATA

local function Name(list) local id = ns.BestRank(list) return id and ns.SpellName(id) end
local function BuffName(list, english) return ns.SpellName(list[1]) or english end

local BUFFS = {
	{ key = "markOfTheWild", frame = "DreamboundMarkOfTheWildFrame", label = "Mark of the Wild", icon = 136078,
		list = D.markOfTheWild, group = D.giftOfTheWild, groupName = "Gift of the Wild", party = true,
		levels = { 1, 10, 20, 30, 40, 50, 60 }, -- each rank's spell level (Classic)
		duration = 3600 }, -- 1 hour on Forever
	{ key = "thorns", frame = "DreamboundThornsFrame", label = "Thorns", icon = 136104, list = D.thorns, duration = 600 },
}
ns.BUFFS = BUFFS

local function Names(b)
	local n = { BuffName(b.list, b.label) }
	if b.group then n[#n + 1] = BuffName(b.group, b.groupName) end
	return n
end

for _, b in ipairs(BUFFS) do
	ns.MakeBuffTimer({
		key = b.key, point = b.key .. "Point", frameName = b.frame,
		label = b.label, icon = b.icon,
		warnTime = { min = 0.5, max = 5, step = 0.5 },
		names = function() return Names(b) end,
		active = function() return ns.BestRank(b.list) ~= nil end,
		cast = function() return Name(b.list) end,
		-- in a fight the buff key casts these on you (LibBound 97): a cast right after a press counts
		-- as up (both can also go on someone else, so no other cast does)
		keyIDs = b.list, duration = b.duration,
		explain = ns.Help[b.key],
		goneText = "Missing: click to cast",
	})
end

-- In combat the buff key casts these on you (LibBound 97), but never in a form: a press must not
-- take a bear or a cat out of it.
ns.buffKeyCombatIf = "noform"

-- the buff key (LibBound) also gives Mark of the Wild to the group, on the next member in range
-- missing it (Gift of the Wild counts), while its card is turned on. Thorns stays on you.
for _, b in ipairs(BUFFS) do
	if b.party then
		ns.groupBuffs[#ns.groupBuffs + 1] = { list = b.list, levels = b.levels, key = b.key, -- its Show when choice (LibBound 98)
			names = function() return Names(b) end,
			enabled = function() return ns.db[b.key] ~= false end }
	end
end
