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

function ns.CanBe(race, class) return Has(race.classes, class) end
local ALLIANCE = { Human = true, Dwarf = true, NightElf = true, Gnome = true, SkyborneAlliance = true }
function ns.RaceSide(race) return ALLIANCE[race.key] and 1 or 2 end

-- Any race the class can have, only to look at: how it would play, what it would buy, where it would learn. Your own character stays as it is.
function ns.RaceChoice(char)
	local out, me = {}, ns.Me()
	if char ~= me then out[1] = { "|cff7fe07fBack to " .. (me.name or "yours") .. "|r", function() ns.View(ns.me) end } end
	for _, r in ipairs(ns.RACES) do
		if Has(r.classes, char.class) then
			out[#out + 1] = { ("%s  |cff%s|r"):format(r.name, ns.RaceSide(r) == 1 and "8ab8ffAlliance" or "ff7a6bHorde"), function()
				if not char.look then
					if ns.Race(char) == r then return end
					local level, build, style = ns.Level(char), char.build, char.style
					ns.ViewClass(char.class)
					local look = ns.Who()
					look.level, look.build, look.style, look.race = level, build, style, r.key
				else char.race = r.key end
				ns.Changed()
				ns.RefreshRotation()
			end, ns.Race(char) == r }
		end
	end
	return out
end

function ns.RaceButton(page, after)
	local b = ns.Button(page, "", 88, function(self) ns.Drop(self, ns.RaceChoice(ns.Who())) end)
	b:SetPoint("LEFT", after, "RIGHT", 6, 0)
	ns.Tip(b, "Race", "Your own is found by itself. Choose another to see how it would play, what it would need and where it would learn. Your character stays as it is.")
	function b.Tell(char)
		local race = ns.Race(char)
		b.text:SetText((char.look and "|cff7fd4ff" or "|cfff2ede0") .. (race and race.name:gsub(" %(.*", "") or "Race") .. "|r")
	end
	return b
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

---------------------------------------------------------------
-- Weapons: what a class can learn, and from whom
---------------------------------------------------------------
-- { side, city, name, where, x, y, kinds } (Warcraft Tavern and RankedBoost for WoW Forever)
local MASTERS = {
	{ 1, "Stormwind City", "Woo Ping", "Weller's Arsenal, Trade District", 63.8, 69.0, { 6, 7, 8, 10, 15, 18 } },
	{ 1, "Ironforge", "Buliwyf Stonehand", "Timberline Arms, Military Ward", 61.4, 89.2, { 0, 1, 3, 4, 5, 13 } },
	{ 1, "Ironforge", "Bixi Wobblebonk", "Timberline Arms, Military Ward", 61.9, 89.2, { 15, 16, 18 } },
	{ 1, "Darnassus", "Ilyenia Moonfire", "Warrior's Terrace", 57.6, 46.7, { 2, 10, 13, 15, 16 } },
	{ 2, "Orgrimmar", "Sayoc", "Arms of Legend, Valley of Honor", 81.5, 19.6, { 0, 1, 2, 10, 13, 15, 16 } },
	{ 2, "Thunder Bluff", "Ansekhwa", "Thunder Bluff Weapons, Lower Rise", 40.9, 62.7, { 3, 4, 5, 10 } },
	{ 2, "Undercity", "Archibald", "War Quarter", 57.3, 32.8, { 6, 7, 8, 15, 18 } },
}
function ns.Masters(sub, side)
	local out = {}
	for _, m in ipairs(MASTERS) do
		if not side or m[1] == side then for _, k in ipairs(m[7]) do if k == sub then out[#out + 1] = m end end end
	end
	return out
end

-- The arrow of TomTom, when it is there; otherwise, or with copy, the line to paste into the chat.
function ns.HasArrow() return SlashCmdList and SlashCmdList.TOMTOM_WAY and true or false end
function ns.Waypoint(m, copy)
	local line = ("%s %.1f %.1f %s"):format(m[2], m[5], m[6], m[3])
	if not copy and ns.HasArrow() and pcall(SlashCmdList.TOMTOM_WAY, line) then ns.Say(("The arrow leads to %s in %s."):format(m[3], m[2])) return end
	ns.ShowCopy(m[3] .. ", " .. m[2], "/way " .. line, "Ctrl+C tutaj, potem wklej na czacie i Enter. Działa z addonem TomTom.")
end

-- Every kind the class can hold: { sub, now, later, known, masters }, what is worth learning first.
local ALL = { 0, 1, 4, 5, 7, 8, 6, 10, 13, 15, 2, 3, 18, 16, 19 }
function ns.WeaponSkills(char)
	local class, side, level = ns.CLASSES[char.class], ns.Side(char), ns.Level(char)
	local now, later, out, never = ns.KindsWorth(char, level), level < 60 and ns.KindsWorth(char, 60) or nil, {}, {}
	for i, sub in ipairs(ALL) do
		if class.weapons[sub] then
			local a, b = now[sub], (later or now)[sub]
			out[#out + 1] = { sub = sub, now = a, later = b, known = sub == 19 or char.skills and char.skills[sub] or false, masters = ns.Masters(sub, side), at = i }
		else never[#never + 1] = sub end
	end
	local function rank(o) return math.max(o.now and o.now[1] or -999, o.later and o.later[1] - 0.01 or -999) end
	table.sort(out, function(a, b)
		local x, y = rank(a), rank(b)
		if x ~= y then return x > y end
		return a.at < b.at
	end)
	-- Worth a trip now: clearly better than everything already known.
	-- Bows, guns and the like stand apart from what is held in the hands, and come second.
	local SHOOT, go = { [2] = true, [3] = true, [16] = true, [18] = true, [19] = true }, nil
	for turn = 1, 2 do
		local have = -999
		for _, o in ipairs(out) do if o.known and o.now and (SHOOT[o.sub] or false) == (turn == 2) then have = math.max(have, o.now[1]) end end
		for _, o in ipairs(go and {} or out) do
			if not o.known and o.now and (SHOOT[o.sub] or false) == (turn == 2) and #o.masters > 0 and not (o.sub == 6 and level < 20) and o.now[1] > have + 0.5 and (not go or o.now[1] > go.now[1]) then go = o end
		end
	end
	return out, never, char.skills and go or nil
end
