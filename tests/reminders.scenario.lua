--@moods: mark thorns page
-- "Show when" per reminder (LibBound 98): Always, Only in a group, Hide in raid. It gates the card, its
-- warning and what the buff key casts; the Reminders page has a row per reminder.
local T = dofile(wb.dir .. "/tests/_druid.lua")
local R = dofile(wb.dir .. "/Libs/LibBound/tests/reminders.lua")
local m = wb.mood
local KNOWN = { mark = { 1126 }, thorns = { 467 } }
T.druid(KNOWN[m] or {})
wb.login()
local ns = wb.ns
wb.advance(7)
if m == "mark" then
	R.Card(ns, "markOfTheWild", "DreamboundMarkOfTheWildFrame", { spell = "Mark of the Wild", key = "DreamboundBuffKey" })
elseif m == "thorns" then
	R.Card(ns, "thorns", "DreamboundThornsFrame", { spell = "Thorns", key = "DreamboundBuffKey" })
elseif m == "page" then
	R.Rows(ns, { "Mark of the Wild", "Thorns", "Well-Rested", "Well Fed", "Camp Benefits" })
	R.Sliders(ns, { "Mark of the Wild", "Thorns" })
end
