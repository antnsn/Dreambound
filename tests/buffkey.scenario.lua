--@moods: self group giftbuffed far dead markoff thorns nothing bind combat unreadable low
-- the buff key (LibBound): each press casts the next thing needed: the top card's spell (your own
-- buffs), else Mark of the Wild on the next party member in range who is missing it
local T = dofile(wb.dir .. "/tests/_druid.lua")
local m = wb.mood
T.druid(m == "low" and { 1126, 5232, 9885, 467 } or { 1126, 467 }) -- Mark of the Wild, Thorns
local s = wb.state
local function aura(name) return { name = name, spellId = 1, duration = 1800, expirationTime = 9999999, sourceUnit = "player" } end
if m ~= "self" then s.auras.player = { aura("Mark of the Wild"), aura("Thorns") } end
local db = {}
if m == "markoff" then db.markOfTheWild = false end
wb.login({ saved = { DreamboundDB = db } })
local G = wb.G
local bound = {}
G.SetOverrideBindingClick = function(owner, prio, key, button) bound[key] = button end
G.ClearOverrideBindings = function() bound = {} end
G.UnitCanAssist = function(_, unit) return wb.unit(unit) ~= nil end -- not in the stub
if m ~= "self" and m ~= "nothing" and m ~= "bind" then
	local p = { unit = "party1", name = "Friend", classFile = "WARRIOR" }
	if m == "low" then p.level = 22 end
	if m == "far" then p.far = true end
	if m == "dead" then p.dead = true end
	local members = { p }
	if m == "unreadable" then members[2] = { unit = "party2", name = "Other", classFile = "MAGE" } end
	wb.join(members)
	if m == "unreadable" then s.auras.party1 = { { name = nil, spellId = 1 } } end -- names hidden from addons
	if m == "giftbuffed" then s.auras.party1 = { aura("Gift of the Wild") } end
	if m == "thorns" then s.auras.party1 = { aura("Mark of the Wild") } end -- has the Mark, no Thorns
end
wb.advance(7) -- the cards look every few seconds
local key = wb.frame("DreamboundBuffKey")
wb.check(key ~= nil, "the buff key button exists")
local macro = key and key:GetAttribute("macrotext") or ""

if m == "self" then
	wb.expect("your own missing buff first (the top card)", macro, "/cast [nocombat,@player] Mark of the Wild")
elseif m == "group" then
	wb.expect("then the party member missing Mark of the Wild", macro, "/cast [nocombat,@party1] Mark of the Wild")
elseif m == "low" then
	wb.expect("a level 22: rank 2 (level 10), rank 7 (60) is too high", key:GetAttribute("spell"), 5232)
	wb.expect("cast by spell ID", key:GetAttribute("type"), "spell")
elseif m == "giftbuffed" or m == "far" or m == "dead" or m == "markoff" or m == "thorns" or m == "nothing" then
	wb.expect("nothing to cast (" .. m .. ")", macro, "")
	key:GetScript("PostClick")(key, "LeftButton", false)
	wb.check(wb.printed("nothing to buff"), "a press says there's nothing to do")
elseif m == "bind" then
	wb.ns.db.buffKey = "F"
	wb.ns.BindBuffKey()
	wb.expect("the key clicks the button", bound.F, "DreamboundBuffKey")
	wb.ns.db.buffKey = nil
	wb.ns.BindBuffKey()
	wb.expect("and is let go when cleared", bound.F, nil)
elseif m == "combat" then
	wb.join({ { unit = "party1", name = "Friend", classFile = "WARRIOR" } })
	wb.combat(true)
	wb.advance(2)
	-- in combat: your own buffs on you, one per press (LibBound 97)
	wb.expect("in combat the key casts your buffs in turn", key:GetAttribute("macrotext"),
		"/castsequence [@player,noform] reset=combat Mark of the Wild, Thorns") -- never in a form
	wb.expect("as a macro", key:GetAttribute("type"), "macro")
	wb.form(1) -- a bear, mid-fight
	wb.expect("in a form a press casts nothing, so you stay a bear", wb.press(key), nil)
	wb.form(0)
	wb.expect("out of it the first buff", wb.press(key), "Mark of the Wild")
	wb.combat(false)
	wb.advance(1)
	wb.expect("after the fight it is the group's buff again", key:GetAttribute("macrotext"), macro)
	wb.expect("as a macro still", key:GetAttribute("type"), "macro")
elseif m == "unreadable" then
	wb.expect("a member whose buffs can't be read is skipped", macro, "/cast [nocombat,@party2] Mark of the Wild")
end
