-- Which race a character is, and what of it matters for its build.
local _, ns = ...

local function Has(list, word) return (" " .. list .. " "):find(" " .. word .. " ", 1, true) ~= nil end
local function Id(s, class) return s.ids and s.ids[class] or s[1] end

local function Known(id)
	local ask = C_SpellBook and C_SpellBook.IsSpellKnownOrInSpellBook
	if not ask then return false end
	local ok, yes = pcall(ask, id)
	return ok and not ns.Hidden(yes) and yes or false
end

-- Told by the skills of the race themselves; the name of the race is only the second way, as the Skyborne have two sets.
local function Ask(class)
	local best, most
	for _, r in ipairs(ns.RACES) do
		local n = 0
		for _, s in ipairs(r) do if Known(Id(s, class)) then n = n + 1 end end
		if n > (most or 1) then best, most = r.key, n end
	end
	if best then return best end
	local _, token = UnitRace("player")
	for _, r in ipairs(ns.RACES) do if r.key == token then return token end end
end

function ns.Race(char)
	if char == ns.Me() then char.race = Ask(char.class) or char.race end
	for _, r in ipairs(ns.RACES) do if r.key == char.race then return r end end
	if char == ns.Me() then return end
	for _, r in ipairs(ns.RACES) do if Has(r.classes, char.class) then return r end end -- a class you only look at: the first that fits
end

-- The races a class can have, to choose from for a character you do not play now.
function ns.RaceChoice(char)
	local out = {}
	for _, r in ipairs(ns.RACES) do
		if Has(r.classes, char.class) then out[#out + 1] = { r.name, function() char.race = r.key ns.Changed() ns.RefreshRotation() end, ns.Race(char) == r } end
	end
	return out
end

-- { id, use, bar, what, when } in the order: more damage, rescue, after the fight, on the road; what works by itself comes last without "use".
local ORDER = { use = 1, save = 2, after = 3, way = 4 }
function ns.RaceSkills(char)
	local race, role, out = ns.Race(char), ns.Build(char).role, {}
	for i, s in ipairs(race or {}) do
		if not s.only or Has(s.only, char.class) then
			out[#out + 1] = { id = Id(s, char.class), use = s.use, bar = s.bar, what = s.what, when = s.when and (s.when[char.class] or s.when[role] or s.when.any), at = (ORDER[s.use] or 9) * 10 + i }
		end
	end
	table.sort(out, function(a, b) return a.at < b.at end)
	return out, race
end
