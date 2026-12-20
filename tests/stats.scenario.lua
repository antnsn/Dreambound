--@moods: presets off
-- the stats panel beside the character sheet (LibBound Stats, tests/stats.lua): each spec shows
-- its rows in order and is never empty, rows are switched on the Stats page, hit reads "x% / cap",
-- the master switch turns it all off, and the text stays inside the box
local T = dofile(wb.dir .. "/tests/_druid.lua")
T.druid({ 1126 })
if wb.mood == "off" then
	wb.login({ saved = { DreamboundDB = { stats = false } } })
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Off(wb.ns)
else
	wb.login()
	wb.advance(7)
	local S = dofile(wb.dir .. "/Libs/LibBound/tests/stats.lua")
	S.Fake()
	local s = wb.state
	S.Run(wb.ns, {
		{ trees = { 0, 0, 0 }, name = "Cat", rows = { "agi", "str", "ap", "crit" } }, -- no talent point yet
		{ trees = { 31, 0, 20 }, name = "Balance", rows = { "sp", "spellhit", "scrit", "int" } },
		{ trees = { 0, 31, 20 }, name = "Cat", rows = { "agi", "str", "ap", "crit" } },
		-- the same tree in Bear Form (it runs on rage)
		{ trees = { 0, 31, 20 }, name = "Bear", rows = { "def", "dodge", "armor", "sta" },
			before = function() s.player.powerType = 1 end, after = function() s.player.powerType = 0 end },
		{ trees = { 5, 10, 36 }, name = "Restoration", rows = { "heal", "spi", "int", "scrit" } },
	})
end
