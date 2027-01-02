-- The list itself: what this character should have at its level, what of that it has, and what the rest costs.
local _, ns = ...

local NAMES = { [1] = "Head", [2] = "Neck", [3] = "Shoulder", [5] = "Chest", [6] = "Belt", [7] = "Legs", [8] = "Boots", [9] = "Wrists",
	[10] = "Gloves", [11] = "Ring", [12] = "Trinket", [16] = "Cloak" }
local ORDER = { 5, 7, 1, 3, 10, 8, 9, 6, 16, 2, 11, 12 }
local WORN = { [16] = 15, [12] = 13 } -- where a cloak is worn; the rest have the same number
local CASTER = { spell = true, heal = true }
local BLUNT = { [4] = true, [5] = true, [10] = true }

---------------------------------------------------------------
-- The gear list, taken apart the first time a slot is needed
---------------------------------------------------------------
local parsed = {}
local function Gear(slot)
	if parsed[slot] then return parsed[slot] end
	local out = {}
	for line in (ns.GEAR[slot] or ""):gmatch("[^\n]+") do
		local id, name, icon, q, level, class, sub, mask, armor, dps, speed, craft, stats =
			line:match("^(%d+)|(.-)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|([%d.]+)|([%d.]+)|([%d.]+)|(c?)|(.*)$")
		if id then
			local st = {}
			for k, v in stats:gmatch("([%w_]+)=([%-%d.]+)") do st[k] = tonumber(v) end
			if armor ~= "0" then st.ar = tonumber(armor) end
			if dps ~= "0" then st.dps = tonumber(dps) end
			out[#out + 1] = { id = tonumber(id), name = name, icon = tonumber(icon), q = tonumber(q), level = tonumber(level), class = tonumber(class),
				sub = tonumber(sub), mask = tonumber(mask), speed = tonumber(speed), craft = craft == "c", stats = st }
		end
	end
	if slot == 17 then for _, i in ipairs(out) do i.slot2h = true end end
	parsed[slot] = out
	ns.GEAR[slot] = nil -- the text is not needed any more
	return out
end
ns.Gear = Gear

-- The stats of one thing by its number, without taking the lists apart for it.
local stats_of = {}
function ns.KnownStats(id)
	if not id then return end
	local st = stats_of[id]
	if st ~= nil then return st or nil end
	st = false
	for _, all in ipairs({ ns.GEAR, ns.LOOT }) do
		for slot, text in pairs(all) do
			local at = text:sub(1, #tostring(id) + 1) == id .. "|" and 1 or text:find("\n" .. id .. "|", 1, true)
			if at and not st then
				local armor, dps, stats = text:match("^\n?%d+|[^|]*|%d+|%d+|%d+|%d+|%d+|%d+|([%d.]+)|([%d.]+)|[%d.]+|[^|]*|([^\n]*)", at)
				if stats then
					st = {}
					for k, v in stats:gmatch("([%w_]+)=([%-%d.]+)") do st[k] = tonumber(v) end
					if armor ~= "0" then st.ar = tonumber(armor) end
					if dps ~= "0" then st.dps = tonumber(dps) end
				end
			end
		end
	end
	-- A list already taken apart.
	for slot = 1, st and 0 or 28 do
		for part = 1, 2 do
			for _, item in ipairs((part == 1 and parsed[slot] or part == 2 and ns.LootParsed[slot]) or {}) do if item.id == id then st = item.stats end end
		end
	end
	if not st then
		local armor, dps, stats = ns.OTHER:match("\n" .. id .. "|([%d.]+)|([%d.]+)|([^\n]*)")
		if stats then
			st = {}
			for k, v in stats:gmatch("([%w_]+)=([%-%d.]+)") do st[k] = tonumber(v) end
			if armor ~= "0" then st.ar = tonumber(armor) end
			if dps ~= "0" then st.dps = tonumber(dps) end
		end
	end
	stats_of[id] = st
	return st or nil
end

-- What the stats of a build are worth at a level.
function ns.Weights(char, level)
	local build = ns.Build(char)
	if level >= 60 then build.max.sixty = true return build.max end
	for _, band in ipairs(ns.LEVELING[char.class][build.id] or {}) do if level <= band[1] then return band[2] end end
	return build.lv
end

local speeds
local function Speed(id) -- of a weapon you wear; nil when it is not in the list
	if not speeds then
		speeds = {}
		for _, slot in ipairs({ 13, 15, 17, 21, 22 }) do for _, item in ipairs(Gear(slot)) do speeds[item.id] = item.speed end end
	end
	return speeds[id]
end

-- dps: which weight the weapon's damage counts with (main hand, off hand or ranged)
local SPEED = { dps = { "speed", "at" }, odps = { "ospeed", "oat" }, rdps = { "rspeed", "rat" } }
local function Score(stats, weights, dps, speed)
	local sum = 0
	local s = SPEED[dps]
	if s and speed and speed > 0 and weights[s[1]] then sum = math.max(-(weights.span or 0.6), math.min(weights.span or 0.6, speed - weights[s[2]])) * weights[s[1]] end
	for k, v in pairs(stats or {}) do
		sum = sum + v * (k == "dps" and (weights[dps or "dps"] or 0) or weights[k] or 0)
	end
	return sum
end

-- What an enchant gives, with its damage a hit made into damage a second of that weapon.
local enchants = {}
local function Enchant(id)
	if not id or not ns.ENCH[id] then return end
	local e = enchants[id]
	if not e then
		local name, stats = ns.ENCH[id]:match("^(.-)|(.*)$")
		e = { name = name, stats = {} }
		for k, v in stats:gmatch("([%w_]+)=([%-%d.]+)") do e.stats[k] = tonumber(v) end
		e.wd, e.stats.wd = e.stats.wd, nil
		e.dps, e.stats.dps = e.stats.dps, nil
		e.known = e.wd or e.dps or next(e.stats)
		enchants[id] = e
	end
	return e
end
ns.Enchant = Enchant
local function EnchantDps(id, speed)
	local e = Enchant(id)
	return e and (e.dps or 0) + (e.wd or 0) / (speed or 2.6) or 0
end
local function EnchantScore(id, weights, dps, speed)
	local e = Enchant(id)
	if not e then return 0 end
	return Score(e.stats, weights) + EnchantDps(id, speed) * (dps and weights[dps] or 0)
end
-- What a weapon does by itself: strikes and buffs that fire by chance.
local procs = {}
function ns.Proc(id)
	local p = procs[id]
	if p == nil then
		p = false
		if ns.WPROC[id] then
			local name, stats = ns.WPROC[id]:match("^(.-)|(.*)$")
			p = { name = name, stats = {} }
			for k, v in stats:gmatch("([%w_]+)=([%-%d.]+)") do p.stats[k] = tonumber(v) end
			p.known = next(p.stats) ~= nil
		end
		procs[id] = p
	end
	return p or nil
end
-- On a weapon a strike counts like the weapon's own damage. On armor, rings and trinkets it is plain damage a second:
-- worth 14 attack power, less at 60 where the numbers are told in attack power of a full raid; for casters by what spell power brings.
local function ProcScore(id, weights, dps)
	local p = ns.Proc(id)
	if not p then return 0 end
	if dps then return Score(p.stats, weights, dps) end
	local sum = 0
	for k, v in pairs(p.stats) do
		if k == "dps" then sum = sum + v * ((weights.dps or weights.rdps or 0) > 3 and (weights.sixty and 4 or 6.4) or (weights.sp or 0) > 0 and (weights.sixty and 1.35 or 3) or 0)
		else sum = sum + v * (weights[k] or 0) end
	end
	return sum
end
local function ItemScore(item, weights, dps, speed) return Score(item.stats, weights, dps, speed or item.speed) + ProcScore(item.id, weights, dps) end
ns.ItemScore = ItemScore
-- Everything a worn thing gives, its enchant too.
local function WornScore(worn, weights, dps)
	if not worn then return 0 end
	local speed = worn.speed or dps and Speed(worn.id)
	return ItemScore(worn, weights, dps, speed) + EnchantScore(worn.ench, weights, dps, speed)
end

ns.WornScore = WornScore

local function Usable(char, class, item, level)
	if item.level > level then return false end
	if item.mask > 0 and bit.band(item.mask, class.mask) == 0 then return false end
	if item.class == 2 then
		if not class.weapons[item.sub] then return false end
		return true -- also a kind not learned yet: a weapon master teaches it, and the list says so
	end
	if item.sub == 0 then return true end -- rings, necks, held things
	local from = class.armor[item.sub]
	return from ~= nil and level >= from
end

-- The most one thing may cost in Economy. Grows with the level.
function ns.Limit(level) return 50 * level * level * ns.db.budget / 100 end

---------------------------------------------------------------
-- Weapons and armor
---------------------------------------------------------------
-- always: a weapon. Something is shown for every level, also when it is no better than yours; ench is the enchant it is compared with.
local function Choose(char, slots, level, weights, dps, now, mode, filter, always)
	local class = ns.CLASSES[char.class]
	local list, tsm = {}, ns.HasPrices()
	local limit, listed_n = ns.Limit(level), 0
	for _, slot in ipairs(slots) do
		for _, item in ipairs(Gear(slot)) do
			if Usable(char, class, item, level) and not char.hide[item.id] and (not filter or filter(item)) then
				local score = ItemScore(item, weights, dps)
				local gain = score - now
				if always and score > 0 and item.level >= level - 15 or gain > 0 and gain >= now * 0.05 then
					local own = ns.Have(char, item.id) + ns.Bought(char, item.id) > 0
					local price, listed = ns.Price(item.id)
					local here = own or listed or not tsm
					list[#list + 1] = { item = item, gain = gain, score = score, own = own, price = price, pay = own and 0 or price or 0, away = not here }
					if here then listed_n = listed_n + 1 end
				end
			end
		end
	end
	local ask = { slots = slots, level = level, weights = weights, dps = dps, now = now, mode = mode, filter = filter }
	-- Of those nobody sells right now only what beats everything that is for sale: to know what to wait for, or to go and get.
	if listed_n > 0 then
		local best, keep = -math.huge, {}
		for _, c in ipairs(list) do if not c.away then best = math.max(best, c.gain) end end
		for _, c in ipairs(list) do if not c.away or c.gain > best then keep[#keep + 1] = c end end
		list = keep
	end
	if mode == "eco" then
		local cheap = {}
		for _, c in ipairs(list) do if c.pay <= limit then cheap[#cheap + 1] = c end end
		if #cheap > 0 or not always then list = cheap end -- a weapon is always shown, a dear one if nothing else is there
		for _, c in ipairs(list) do c.worth = c.gain > 0 and c.gain / (c.pay + limit * 0.25) or c.gain end
	else
		for _, c in ipairs(list) do c.worth = c.gain end
	end
	table.sort(list, function(a, b)
		if (a.away or false) ~= (b.away or false) then return not a.away end
		if a.worth ~= b.worth then return a.worth > b.worth end
		if a.pay ~= b.pay then return a.pay < b.pay end
		return a.item.id < b.item.id
	end)
	-- Only what asks for no profession; the best eight of those, and three that are not for sale now.
	local out, n = {}, { [false] = 0, [true] = 0 }
	for _, c in ipairs(list) do
		local away = c.away or false
		if n[away] < (away and 3 or 8) and ns.Free(c.item.id) then out[#out + 1] = c n[away] = n[away] + 1 end
	end
	return out, ask
end

local SKILLNAME = { [0] = "axes", [1] = "two-handed axes", [2] = "bows", [3] = "guns", [4] = "maces", [5] = "two-handed maces", [6] = "polearms", [7] = "swords", [8] = "two-handed swords",
	[10] = "staves", [13] = "fist weapons", [15] = "daggers", [16] = "thrown weapons", [18] = "crossbows", [19] = "wands" }
-- Who teaches what: the cities of the weapon masters, Alliance and Horde.
local TEACH = {
	[0] = { "Ironforge", "Orgrimmar" }, [1] = { "Ironforge", "Orgrimmar" }, [2] = { "Darnassus", "Orgrimmar" }, [3] = { "Ironforge", "Thunder Bluff" },
	[4] = { "Ironforge", "Thunder Bluff" }, [5] = { "Ironforge", "Thunder Bluff" }, [6] = { "Stormwind", "Undercity" }, [7] = { "Stormwind", "Undercity" }, [8] = { "Stormwind", "Undercity" },
	[10] = { "Stormwind, Darnassus", "Orgrimmar, Thunder Bluff" }, [13] = { "Ironforge, Darnassus", "Orgrimmar" }, [15] = { "Stormwind, Ironforge, Darnassus", "Orgrimmar, Undercity" },
	[16] = { "Ironforge, Darnassus", "Orgrimmar" }, [18] = { "Stormwind, Ironforge", "Undercity" },
}
local POLISH = { [0] = "topory jednoręczne", [1] = "topory dwuręczne", [2] = "łuki", [3] = "strzelby", [4] = "maczugi jednoręczne", [5] = "maczugi dwuręczne", [6] = "broń drzewcowa", [7] = "miecze jednoręczne", [8] = "miecze dwuręczne",
	[10] = "kostury", [13] = "broń pięściowa", [15] = "sztylety", [16] = "broń miotana", [18] = "kusze", [19] = "różdżki" }
function ns.KindName(sub) return POLISH[sub], SKILLNAME[sub] end
-- The kind of weapon this character still has to learn before it can hold the thing, or nil; the cities that teach it, and its name in Polish.
function ns.ToLearn(char, item)
	if item and item.class == 2 and char.skills and not char.skills[item.sub] then
		local side, t = ns.Side(char), TEACH[item.sub]
		return SKILLNAME[item.sub] or "this kind of weapon", t and (side and t[side] or t[1] .. " or " .. t[2]) or nil, POLISH[item.sub]
	end
end
-- The same as one line for the windows.
function ns.LearnLine(char, item)
	local learn, where = ns.ToLearn(char, item)
	if not learn then return end
	return ("Before you get %s: learn %s first%s.%s"):format(item.name or "it", learn, where and ", weapon master in " .. where or "", item.sub == 6 and char.level < 20 and " Polearms from level 20." or "")
end

-- What would beat this line, and why it is not the one on it.
function ns.Better(row, most)
	local char, ask, out = ns.Who(), row.ask, {}
	if not ask then return out end
	local class, limit = ns.CLASSES[char.class], ns.Limit(ask.level)
	local than = row.item and ItemScore(row.item, ask.weights, ask.dps) or ask.now
	for _, slot in ipairs(ask.slots) do
		for _, item in ipairs(Gear(slot)) do
			local may = item.level <= ask.level and (item.mask == 0 or bit.band(item.mask, class.mask) ~= 0) and (not ask.filter or ask.filter(item))
			if may and item.class == 2 then may = class.weapons[item.sub] and true or false
			elseif may and item.sub ~= 0 then may = class.armor[item.sub] ~= nil and ask.level >= class.armor[item.sub] end
			local score = may and ItemScore(item, ask.weights, ask.dps) or 0
			if score > than and (not row.item or item.id ~= row.item.id) then out[#out + 1] = { item = item, score = score, gain = ask.now > 0 and (score / ask.now - 1) * 100 or nil } end
		end
	end
	table.sort(out, function(a, b) if a.score ~= b.score then return a.score > b.score end return a.item.id < b.item.id end)
	for i = #out, (most or 4) + 1, -1 do out[i] = nil end
	for _, c in ipairs(out) do
		local item = c.item
		local price, listed = ns.Price(item.id)
		if char.hide[item.id] then c.why = "you hid it"
		elseif ns.Free(item.id) == false then c.why = "asks for a profession"
		elseif ns.HasPrices() and not listed then c.why = "not at the auction house"
		elseif ask.mode == "eco" and (price or 0) > limit then c.why = ("dearer than Economy: %s"):format(ns.Money(price))
		else c.why = price and ("for sale: %s"):format(ns.Money(price)) or "no price" end
	end
	return out
end

local function GearRow(char, key, label, list, ask, now, wear, base)
	local at = (char.pick[key] or 1)
	if at > #list then at = 1 end
	local c = list[at]
	if not c then return end
	local item = c.item
	local have, coming = ns.Have(char, item.id), ns.Bought(char, item.id)
	local better = now > 0 and ("+%d%%"):format(c.gain / math.max(now, 1) * 100 + 0.5) or wear and "yours gives 0" or "empty slot"
	if now > 0 and c.gain / now > 5 then better = "far better" end
	return { kind = "gear", key = key, slot = label, id = item.id, name = item.name, icon = item.icon, q = item.q, need = 1, have = math.min(1, have),
		coming = math.min(1, coming), price = c.price, at = at, of = #list, item = item, wear = wear, section = base, ask = ask, list = list, now = now,
		note = ("%s   |cff7fe07f%s|r%s%s"):format(label, better, item.stats.dps and ("   %.1f dps, speed %.1f"):format(item.stats.dps, item.speed) or "",
			"") }
end

local Enchants -- further down
local ENCHKEY = { dps = 16, odps = 17, rdps = 18 }
-- The enchant a weapon is compared with: the one chosen in the list, else the one you have, else the best for the build. False: none.
function ns.WithEnchant(char, item, weights, dps)
	local list = Enchants(char, { kind = 2, at = ENCHKEY[dps], two = dps == "dps" and item.slot2h or false, sub = item.sub, speed = item.speed }, weights, dps)
	if char.with == 0 then return false end
	local mine = char.worn[ENCHKEY[dps]] and char.worn[ENCHKEY[dps]].ench
	for _, want in ipairs({ char.with or 0, mine or 0 }) do
		for _, e in ipairs(list) do if e.id == want then return e, list end end
	end
	return list[1], list
end

-- A weapon says how it does against yours: as it comes, and with that enchant on it.
local function WeaponRow(char, row, c, ask, now)
	local item = c.item
	local e = ns.WithEnchant(char, item, ask.weights, ask.dps)
	local bare = now > 0 and (c.score / now - 1) * 100
	local with = now > 0 and e and ((c.score + e.score) / now - 1) * 100
	local p = ns.Proc(item.id)
	local function pct(v) return v > 500 and "|cff7fe07ffar better|r" or ("%s%+.0f%%|r"):format(v >= 0.5 and "|cff7fe07f" or v <= -0.5 and "|cffff7a5c" or "|cffb8b2a4", v) end
	row.bare, row.with, row.withName, row.away = bare, with, e and e.name, c.away
	row.weak = bare and bare < 5 or false
	row.note = ("%.1f%s dps, %.1f sec   %s%s"):format(item.stats.dps or 0, p and p.stats.dps and ("|cff73b8ff+%.1f|r"):format(p.stats.dps) or "", item.speed,
		bare and pct(bare) or row.wear and "|cff7fe07fyours gives 0|r" or "|cff7fe07fempty slot|r", with and ("   %s with %s"):format(pct(with), e.name) or e and ("   |cffb8b2a4with %s|r"):format(e.name) or "")
end

-- Builds whose best skills only work with a dagger (15): Mutilate with two, Ambush and Backstab in the main hand.
local ONLY = { assassination = { main = 15, off = 15 }, subtlety = { main = 15 } }
-- At 60 Hemorrhage takes over from the skills that need a dagger, and hits harder with a slow weapon of another kind.
function ns.OnlyWeapon(build, level) return level >= 60 and build.id == "subtlety" and {} or ONLY[build.id] or {} end

local function item_text(i) return i.stats.dps and ("   |cffb8b2a4%.1f dps, %.1f sec|r"):format(i.stats.dps, i.speed) or "" end

local function AddGear(plan, char, level, mode)
	local build, style = ns.Build(char), ns.Style(char)
	local w = ns.Weights(char, level)
	local worn = char.worn
	local class = ns.CLASSES[char.class]
	local function value(slot, dps) return WornScore(worn[slot], w, dps) end
	local function add(section, key, label, now, on, at, dps, list, ask)
		-- Everything is told in one measure, the one of the best gear: percent of all damage, or of all your gear, with the best enchants.
		local place = at or dps == "dps" and 16 or dps == "rdps" and 18 or 17
		if next(worn) then
			local keep = {}
			for _, c in ipairs(list) do
				local best, b, had, plus = ns.Worth(char, key, place, c.item.id)
				c.percent = best and best.Better(b, had, plus)
				if section == "weapon" or not c.percent or c.percent >= 0.05 then keep[#keep + 1] = c c.n = #keep end
			end
			list = keep
			if mode == "max" then
				table.sort(list, function(a, b)
					if (a.away or false) ~= (b.away or false) then return not a.away end
					local x, y = a.percent or -99, b.percent or -99
					if x ~= y then return x > y end
					return a.n < b.n
				end)
			end
		end
		local row = GearRow(char, key, label, list, ask, now, on)
		if row then
			row.place, row.away = place, list[row.at].away or row.away
			local c = list[row.at]
			if c.percent then
				row.weak = section == "weapon" and c.percent < 0.05 or false
				local best, b, had, plus = ns.Worth(char, key, place, c.item.id)
				local ench = best.BestEnch(b)
				row.note = ("%s   %s%s%s"):format(label, ns.Percent(c.percent, true), ench and (" |cffb8b2a4with %s|r"):format(ench) or "", item_text(row.item))
			end
			if dps and not c.percent then WeaponRow(char, row, c, ask, now) end
			if row.away then row.weak = true end -- seen, but not ticked: there is nothing to buy
			local learn = ns.ToLearn(char, row.item)
			if learn then row.note = ("|cffff9a5clearn %s first|r   "):format(learn) .. row.note end
			-- The other hand is told together with this very one.
			if key == "main" or key == "off" then ns.ShopPair(char, key, row.item.id) end
			row.section = section
			plan.rows[#plan.rows + 1] = row
		end
		return row
	end

	if style == "dual" and level < (class.dual > 0 and class.dual or 61) then style = "2h" end
	local main = value(16, "dps")
	local weapon
	if style == "2h" then
		ns.ShopPair(char)
		local now = main + value(17, "odps")
		weapon = add("weapon", "2h", "Two-hander", now, worn[16], nil, "dps", Choose(char, { 17 }, level, w, "dps", now, mode, nil, true))
		local from = ns.DualFrom(char)
		if from and weapon then weapon.note = ("|cffffd100Two weapons only from level %d.|r   "):format(from) .. weapon.note end
	else
		if worn[16] and worn[16].two then main = main * 0.6 end -- one two-hander stands for both hands
		local only = ns.OnlyWeapon(build, level)
		if only.main and worn[16] and worn[16].sub ~= only.main then main = main * 0.6 end
		weapon = add("weapon", "main", "Main hand", main, worn[16], nil, "dps", Choose(char, { 13, 21 }, level, w, "dps", main, mode, only.main and function(i) return i.sub == only.main end, true))
		local slots = style == "dual" and { 13, 22 } or style == "shield" and { 14 } or { 23 }
		local label = style == "dual" and "Off hand" or style == "shield" and "Shield" or "Held in off hand"
		local now = value(17, "odps")
		add("weapon", "off", label, now, worn[17], nil, style == "dual" and "odps" or nil, Choose(char, slots, level, w, "odps", now, mode, function(i) return (not weapon or i.id ~= weapon.id) and (not only.off or i.sub == only.off) end, style == "dual"))
	end
	if (w.rdps or 0) > 0 then
		local now = value(18, "rdps")
		add("weapon", "ranged", CASTER[build.role] and "Wand" or "Ranged", now, worn[18], nil, "rdps", Choose(char, { 15 }, level, w, "rdps", now, mode, nil, true))
	end
	for _, slot in ipairs(ORDER) do
		local at = WORN[slot] or slot
		if slot == 11 or slot == 12 then
			-- Two places for rings and two for trinkets, and never the same thing in both. The best new one goes where the weaker one is, the next best against the other.
			local a, b = at, at + 1
			if value(b) < value(a) then a, b = b, a end
			local first
			for n = 1, 2 do
				local here, there = n == 1 and a or b, n == 1 and b or a
				local now = value(here)
				local row = add("armor", "s" .. slot .. (n == 2 and "b" or ""), NAMES[slot] .. " " .. (here - at + 1), now, worn[here], here, nil, Choose(char, { slot }, level, w, nil, now, mode, function(i)
					return not (worn[a] and worn[a].id == i.id) and not (worn[b] and worn[b].id == i.id) and not (first and (first.id == i.id or first.name == i.name))
				end))
				if row then first, row.twin = row.item, worn[there] end
			end
		else
			local now = value(at)
			add("armor", "s" .. slot, NAMES[slot], now, worn[at], at, nil, Choose(char, { slot }, level, w, nil, now, mode))
		end
	end
	return weapon
end

---------------------------------------------------------------
-- Things that get used up
---------------------------------------------------------------
local function For(who, role, mana, blunt, armed)
	if who == "all" then return true end
	if who == "mana" then return mana and not CASTER[role] end
	if who == "cast" then return CASTER[role] end
	if who == "sharp" then return armed and not CASTER[role] and not blunt end
	if who == "blunt" then return armed and not CASTER[role] and blunt end
	return (" " .. who .. " "):find(" " .. role .. " ", 1, true) ~= nil
end

local function AddSupplies(plan, char, level, mode, weapon)
	local role = ns.Build(char).role
	local mana = char.class ~= "WARRIOR" and char.class ~= "ROGUE"
	local held = weapon and weapon.item.sub or char.worn[16] and char.worn[16].sub
	local cap = ns.Limit(level) / 5
	for _, s in ipairs(ns.SUPPLIES) do
		if For(s.who, role, mana, BLUNT[held], held ~= nil) then
			local best, soon
			for i, step in ipairs(s.steps) do
				if step[1] <= level then best = i elseif not soon and step[1] <= level + 3 then soon = step end
			end
			local want = char.want[s.key] or s[mode]
			if best and want > 0 and not char.hide[s.key] then
				-- The strongest one that is for sale (or lies in the bags); in Economy one that is not too dear, if there is one.
				local dear, pick, any
				for i = best, math.max(1, best - 2), -1 do
					local id = s.steps[i][2]
					local p, listed = ns.Price(id)
					local own = ns.Have(char, id) + ns.Bought(char, id) >= want
					if (own or listed or not ns.HasPrices()) and ns.Free(id) then
						any = any or i
						if own or mode ~= "eco" or not p or p <= cap then pick = i break end
					end
				end
				if not pick and any then pick, dear = any, true end
				best = pick
			end
			if best and want > 0 and not char.hide[s.key] then
				local step = s.steps[best]
				local price, listed = ns.Price(step[2])
				local have, coming = ns.Have(char, step[2]), ns.Bought(char, step[2])
				plan.rows[#plan.rows + 1] = { kind = "supply", section = "supply", key = s.key, id = step[2], name = step[3], icon = step[4], q = step[5],
					need = want, have = have, coming = coming, price = price, dear = dear, away = ns.HasPrices() and not listed,
					note = ("%s   |cffb8b2a4%s|r"):format(s.name, step[6]) }
			end
			local _, sold = ns.Price(soon and soon[2] or 0)
			if soon and (sold or not ns.HasPrices()) and want > 0 and not char.hide[s.key] and ns.Free(soon[2]) then
				plan.soon[#plan.soon + 1] = { kind = "soon", section = "soon", key = "soon" .. s.key, id = soon[2], name = soon[3], icon = soon[4], q = soon[5], need = want,
					have = ns.Have(char, soon[2]), coming = ns.Bought(char, soon[2]), price = ns.Price(soon[2]),
					note = ("|cffffd100Level %d|r   |cffb8b2a4%s|r"):format(soon[1], soon[6]) }
			end
		end
	end
end

---------------------------------------------------------------
-- Enchants
---------------------------------------------------------------
local PLACES = { { 17, 16, "Weapon" }, { 13, 16, "Weapon" }, { 14, 17, "Shield" }, { 23, 17, "Held in off hand" }, { 13, 17, "Off hand" }, { 5, 5, "Chest" }, { 9, 9, "Wrists" }, { 10, 10, "Gloves" }, { 8, 8, "Boots" }, { 16, 15, "Cloak" }, { 2, 2, "Neck" } }

local function AddEnchants(plan, char, level, mode)
	local list = ns.ENCHANT_PLAN[ns.Build(char).role]
	local style = ns.Style(char)
	local left = {} -- materials already set aside for the row above
	local gear = {}
	for _, row in ipairs(plan.rows) do if row.kind == "gear" and (not row.weak or char.skip and char.skip[row.id] == false) then gear[row.key] = row end end
	for _, p in ipairs(PLACES) do
		local slot, at, label = p[1], p[2], p[3]
		local fits = not (slot == 17 and style ~= "2h" or slot == 13 and style == "2h" or slot == 14 and style ~= "shield" or slot == 23 and style ~= "off" or slot == 13 and at == 17 and style ~= "dual")
		local key = "e" .. at
		local worn = char.worn[at]
		-- The best one whose materials are all for sale or in the bags; without any of the chosen plan, one of the cheaper plan.
		local function find(plan)
			local best
			for _, e in ipairs(fits and list[slot] or {}) do
				if e[1] == plan and e[2] <= level then
					local all = true
					for _, m in ipairs(ns.ENCHANTS[e[3]].mats) do
						local id = m[1]
						local _, listed = ns.Price(id)
						if ns.HasPrices() and not listed and (left[id] or ns.HaveMat(char, id) + ns.Bought(char, id)) < m[2] then all = false end
					end
					if all then best = e[3] end
				end
			end
			return best
		end
		local best = find(mode) or mode == "max" and find("eco") or nil
		local new = gear[slot == 17 and "2h" or slot == 13 and (at == 17 and "off" or "main") or (slot == 14 or slot == 23) and "off" or "s" .. slot]
		if best and not char.hide[key] and (worn or new) then
			local e = ns.ENCHANTS[best]
			-- A better item is on the list: its enchant waits for it.
			local done = not new and worn and worn.enchanted
			local row = { kind = "enchant", section = "enchant", key = key, spell = best, name = e.name, icon = e.icon, q = 2, need = 1, have = done and 1 or 0, coming = 0,
				mats = {}, skill = e.skill, note = ("%s   |cffb8b2a4on %s|r"):format(label, new and new.name or worn and worn.name or "?") }
			local eff, speed = ns.ENCHOF[best], new and new.item.speed or worn and worn.speed
			if done then
				local e = Enchant(worn.ench)
				if e then row.note = ("%s   |cff7fe07f%s|r   |cffb8b2a4on %s|r"):format(label, e.name, worn.name or "?") end
			elseif at == 16 or at == 17 and style == "dual" then
				local more = EnchantDps(eff, speed)
				if more > 0 then
					row.note = ("%s   |cff7fe07f+%.1f dps|r   |cffb8b2a4on %s|r"):format(label, more, new and new.name or worn and worn.name or "?")
					if new and new.item.stats.dps then
						new.predict = { ns.Enchant(eff).name, new.item.stats.dps + more }
					end
				end
			end
			if not done then
				for _, m in ipairs(e.mats) do
					local id, n = m[1], m[2]
					left[id] = left[id] or (ns.HaveMat(char, id) + ns.Bought(char, id))
					local use = math.min(left[id], n)
					left[id] = left[id] - use
					local price, listed, vendor = ns.Price(id)
					local info = ns.MATS[id]
					row.mats[#row.mats + 1] = { kind = "mat", section = "enchant", key = key .. id, id = id, name = info[1], icon = info[2], q = info[3], need = n, have = use, coming = 0,
						price = price, vendor = vendor, away = ns.HasPrices() and not listed, parent = row, note = vendor and "sold by vendors" or "for " .. label:lower() }
				end
			end
			plan.rows[#plan.rows + 1] = row
			for _, m in ipairs(row.mats) do plan.rows[#plan.rows + 1] = m end
		end
	end
end

---------------------------------------------------------------
-- All together
---------------------------------------------------------------
ns.SECTIONS = { { "weapon", "Weapons" }, { "supply", "Potions, elixirs and food" }, { "armor", "Gear upgrades" }, { "enchant", "Enchants" }, { "soon", "Coming in the next 3 levels" } }

-- Unticked: seen on the list, but not to be bought. Kept by the item, so a better one comes ticked again.
local function SkipKey(row) return row.kind == "mat" and row.parent.spell .. ":" .. row.key or row.id end
local function Skipped(char, row)
	local v = char.skip and char.skip[SkipKey(row)]
	-- One no better than yours is there to look at, not to buy, until you tick it.
	if v == nil then return row.weak or false end
	return v
end

function ns.GetPlan(char)
	if ns.plan and ns.plan.char == char then return ns.plan end
	local level, mode = ns.Level(char), ns.Mode(char)
	local plan = { char = char, rows = {}, soon = {}, missing = 0, ready = 0, cost = 0, unknown = 0, by = {} }
	local weapon = AddGear(plan, char, level, mode)
	AddSupplies(plan, char, level, mode, weapon)
	AddEnchants(plan, char, level, mode)
	for _, row in ipairs(plan.rows) do
		row.missing = math.max(0, row.need - row.have - row.coming)
		local off = char.hide["#" .. row.section]
		local s = plan.by[row.section] or { ready = 0, all = 0, cost = 0, rows = 0 }
		plan.by[row.section] = s
		s.rows = s.rows + 1
		if row.kind == "enchant" then
			row.missing = 0
			local wanted = 0
			for _, m in ipairs(row.mats) do
				if m.have + m.coming < m.need then
					row.missing = row.missing + 1
					if not Skipped(char, m) then wanted = wanted + 1 end
				end
			end
			row.ready = row.have == 1 or row.missing == 0
			row.skip = not row.ready and wanted == 0
			row.part = not row.ready and wanted > 0 and wanted < row.missing
		else
			row.ready = row.missing == 0
			row.skip = not row.ready and Skipped(char, row)
		end
		if not off and not row.skip then
			if row.kind ~= "mat" then
				s.all = s.all + 1
				if row.ready then s.ready = s.ready + 1 plan.ready = plan.ready + 1 end
			end
			if row.kind ~= "enchant" and row.missing > 0 then
				plan.missing = plan.missing + 1
				if row.price then
					local c = row.price * row.missing
					plan.cost, s.cost = plan.cost + c, s.cost + c
					if row.parent then row.parent.cost = (row.parent.cost or 0) + c end
				else
					plan.unknown = plan.unknown + 1
				end
			end
		end
	end
	for _, row in ipairs(plan.soon) do
		row.missing = math.max(0, row.need - row.have - row.coming)
		row.ready = row.missing == 0
		row.skip = not row.ready and Skipped(char, row)
		plan.rows[#plan.rows + 1] = row
	end
	plan.by.soon = { ready = 0, all = #plan.soon, cost = 0, rows = #plan.soon }
	plan.all = 0
	for key, s in pairs(plan.by) do if key ~= "soon" and not char.hide["#" .. key] then plan.all = plan.all + s.all end end
	ns.plan = plan
	return plan
end

-- Ticks or unticks these lines; an enchant stands for its materials.
local function SetWanted(char, rows, on)
	char.skip = char.skip or {}
	for _, row in ipairs(rows) do
		if row.kind == "enchant" then SetWanted(char, row.mats, on)
		elseif not row.ready then if on and row.weak then char.skip[SkipKey(row)] = false else char.skip[SkipKey(row)] = not on or nil end end
	end
end

function ns.ToggleRow(row)
	SetWanted(ns.Who(), { row }, row.skip or row.part or false)
	ns.Changed()
end

-- Everything on the list at once.
function ns.ToggleAll(on)
	SetWanted(ns.Who(), ns.GetPlan(ns.Who()).rows, on)
	ns.Changed()
end

-- How many lines of a part are ticked, and how many could be; of all the list without a part.
function ns.Wanted(section)
	local on, all = 0, 0
	for _, row in ipairs(ns.GetPlan(ns.Who()).rows) do
		if (not section or row.section == section) and row.kind ~= "enchant" and not row.ready and not (row.parent and row.parent.ready) then
			all = all + 1
			if not row.skip then on = on + 1 end
		end
	end
	return on, all
end

function ns.ToggleSection(section)
	local on, all = ns.Wanted(section)
	local rows = {}
	for _, row in ipairs(ns.GetPlan(ns.Who()).rows) do if row.section == section then rows[#rows + 1] = row end end
	SetWanted(ns.Who(), rows, on < all)
	ns.Changed()
end

-- Bought by hand, or taken back.
function ns.Tick(row)
	local char = ns.Who()
	if row.kind == "enchant" then
		if row.have == 1 then return end
		local all = row.missing == 0
		for _, m in ipairs(row.mats) do
			if all then ns.AddBought(char, m.id, -m.need) else ns.AddBought(char, m.id, math.max(0, m.need - m.have - m.coming)) end
		end
	elseif row.missing > 0 then
		ns.AddBought(char, row.id, row.missing)
	else
		ns.AddBought(char, row.id, -math.huge)
	end
	ns.Changed()
end

function ns.Want(row, step)
	local char = ns.Who()
	char.want[row.key:gsub("^soon", "")] = math.max(0, math.min(200, row.need + step))
	ns.Changed()
end

function ns.Pick(row, step)
	local char = ns.Who()
	char.pick[row.key] = (row.at - 1 + step) % row.of + 1
	ns.Changed()
end

function ns.Choose(row, at) ns.Who().pick[row.key] = at ns.Changed() end

---------------------------------------------------------------
-- Any thing against what you wear
---------------------------------------------------------------
local PLACE = { INVTYPE_HEAD = 1, INVTYPE_NECK = 2, INVTYPE_SHOULDER = 3, INVTYPE_CHEST = 5, INVTYPE_ROBE = 5, INVTYPE_WAIST = 6, INVTYPE_LEGS = 7, INVTYPE_FEET = 8, INVTYPE_WRIST = 9,
	INVTYPE_HAND = 10, INVTYPE_FINGER = 11, INVTYPE_TRINKET = 13, INVTYPE_CLOAK = 15, INVTYPE_WEAPON = 16, INVTYPE_WEAPONMAINHAND = 16, INVTYPE_2HWEAPON = 16, INVTYPE_WEAPONOFFHAND = 17, INVTYPE_SHIELD = 17,
	INVTYPE_HOLDABLE = 17, INVTYPE_RANGED = 18, INVTYPE_RANGEDRIGHT = 18, INVTYPE_THROWN = 18 }
local APSTR = { ROGUE = 1, HUNTER = 1, MAGE = 1, PRIEST = 1, WARLOCK = 1 }
local APAGI = { ROGUE = 1, HUNTER = 1 }

local function AttackPower(char, stats) return (stats.ap or 0) + (stats.str or 0) * (APSTR[char.class] or 2) + (stats.agi or 0) * (APAGI[char.class] or 0) end

-- An item from anywhere, ready to be weighed; nil when this character has no use for it.
local seen = {}
local function Read(char, link)
	local id, _, _, loc, _, kind, sub = C_Item.GetItemInfoInstant(link)
	local at = PLACE[loc or ""]
	if not id or not at or kind ~= 2 and kind ~= 4 then return end
	local class = ns.CLASSES[char.class]
	if kind == 2 then if not class.weapons[sub] then return end
	elseif sub ~= 0 and loc ~= "INVTYPE_CLOAK" and class.armor[sub] == nil then return end
	local it = seen[link]
	if not it then
		local stats = ns.ItemStats(link)
		if not stats or not next(stats) and not ns.Proc(id) then return end
		it = { id = id, link = link, at = at, loc = loc, kind = kind, sub = sub, stats = stats, speed = kind == 2 and (ns.WeaponSpeed(link) or Speed(id)) or nil,
			ench = tonumber(link:match("item:%d+:(%d+)") or ""), name = link:match("%[(.-)%]"), two = loc == "INVTYPE_2HWEAPON" }
		if it.ench == 0 then it.ench = nil end
		seen[link] = it
	end
	return it
end

local function Key(at, kind) return at == 16 and "dps" or at == 18 and "rdps" or at == 17 and kind == 2 and "odps" or nil end
local function CanDual(char) local d = ns.CLASSES[char.class].dual return d > 0 and char.level >= d end

-- The best thing in your bags for the other hand, for when a two-hander has to go.
local function Partner(char, w, other, notid)
	local best
	for bag = 0, 5 do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local link = C_Container.GetContainerItemLink and C_Container.GetContainerItemLink(bag, slot)
			local it = link and not ns.Hidden(link) and Read(char, link)
			if it and not it.two and it.id ~= notid then
				local fits = other == 16 and it.at == 16 or other == 17 and (it.at == 17 and (it.kind ~= 2 or CanDual(char)) or it.loc == "INVTYPE_WEAPON" and CanDual(char))
				if fits then
					local score = WornScore(it, w, Key(other, it.kind))
					if not best or score > best.score then best = { score = score, name = it.name } end
				end
			end
		end
	end
	return best
end

local ARMORPLACE = { [1] = "1", [2] = "2", [3] = "3", [5] = "5", [6] = "6", [7] = "7", [8] = "8", [9] = "9", [10] = "10", [11] = "11", [15] = "15" }
-- Every enchant for this thing, the best for these weights first; cheap: the one of the thrifty shopping plan.
function Enchants(char, it, w, key)
	local lists = it.kind == 2 and (it.at == 18 and { "ranged" } or it.two and { "weapon", "two" } or { "weapon" })
		or it.loc == "INVTYPE_SHIELD" and { "shield" } or it.loc == "INVTYPE_HOLDABLE" and { "held" } or { ARMORPLACE[it.at] }
	if it.at == 13 or it.at == 18 and (it.sub == 16 or it.sub == 19) then return {} end -- no scope on a wand or a throwing knife
	local out, have = {}, {}
	-- At 60 the simulator's own answer counts for the weapon in the main hand, not the sum of stats.
	local sim = ns.Level(char) >= 60 and it.kind == 2 and it.at == 16 and ns.ENCHSIM[ns.Build(char).id]
	local function put(id, name, cheap)
		if have[id] then have[id].cheap = have[id].cheap or cheap return end
		local score = EnchantScore(id, w, key, it.speed)
		local rank = sim and (sim[id] or 0) or score
		if rank <= 0 or score <= 0 then return end
		have[id] = { id = id, name = name, score = score, rank = rank, sim = sim and rank, cheap = cheap, dps = key and EnchantDps(id, it.speed) or 0 }
		out[#out + 1] = have[id]
	end
	for _, l in ipairs(lists) do
		for _, e in ipairs(ns.ENCHLIST[l] or {}) do if ns.Level(char) >= e[3] then put(e[1], e[2]) end end
	end
	local slot = it.kind == 2 and (it.two and 17 or 13) or it.loc == "INVTYPE_SHIELD" and 14 or it.loc == "INVTYPE_HOLDABLE" and 23 or it.at == 15 and 16 or it.at
	for _, p in ipairs(it.at ~= 18 and (ns.ENCHANT_PLAN[ns.Build(char).role] or {})[slot] or {}) do
		if p[1] == "eco" and p[2] <= ns.Level(char) then
			for _, e in ipairs(out) do e.cheap = nil end
			put(ns.ENCHOF[p[3]], ns.ENCHANTS[p[3]].name:match("^Enchant .- %- (.*)$") or "?", true)
		end
	end
	table.sort(out, function(a, b) if a.rank ~= b.rank then return a.rank > b.rank end return a.id < b.id end)
	return out
end

function ns.Enchants(...) return Enchants(...) end
ns.EnchantScore = EnchantScore

-- Everything there is to say about an item: against what you wear, with and without enchants, both hands counted.
function ns.Compare(link)
	local char = ns.Me()
	if not char or not char.worn then return end
	local it = Read(char, link)
	if not it then return end
	local worn, w, build = char.worn, ns.Weights(char, char.level), ns.Build(char)
	if it.at == 18 and (w.rdps or 0) == 0 then return end
	local out = { build = build.name, level = it.kind and select(5, C_Item.GetItemInfo(link)) or nil }
	out.early = out.level and out.level > char.level and out.level or nil
	if it.kind == 2 and char.skills and not char.skills[it.sub] then out.learn, out.where = ns.ToLearn(char, { class = 2, sub = it.sub }) end
	local only = ns.OnlyWeapon(build, char.level)
	if only.main and it.at == 16 and it.kind == 2 and it.sub ~= only.main then out.warn = "Your best skills need a dagger" end

	local at, on = it.at, worn[it.at]
	local two = worn[16] and worn[16].two
	local both -- what is in the other hand after the change
	local now = WornScore(on, w, Key(at, it.kind))
	if at == 11 then
		local other = WornScore(worn[12], w)
		if other < now then on, now = worn[12], other end
	elseif at == 13 then
		local other = WornScore(worn[14], w)
		if other < now then on, now = worn[14], other end
	elseif it.two then
		if worn[17] then now = now + WornScore(worn[17], w, "odps") out.over = "both hands" end
	elseif two and (at == 16 or at == 17) then
		-- One hand against a two-hander: with the best you carry for the other hand.
		on, now = worn[16], WornScore(worn[16], w, "dps")
		both = Partner(char, w, at == 16 and 17 or 16, it.id)
		out.partner = both and both.name or false
		out.hand = at == 16 and "off hand" or "main hand"
	elseif it.loc == "INVTYPE_WEAPON" and CanDual(char) and worn[17] and worn[17].class == 2 then
		-- It may go in either hand: where it helps more.
		local main, off = WornScore(it, w, "dps") - now, WornScore(it, w, "odps") - WornScore(worn[17], w, "odps")
		if off > main then at, on, now = 17, worn[17], WornScore(worn[17], w, "odps") out.into = "off hand" else out.into = "main hand" end
	end
	local key = Key(at, it.kind)
	local plus = both and both.score or 0
	local bare = ItemScore(it, w, key, it.speed) + plus
	local with = bare + EnchantScore(it.ench, w, key, it.speed)
	out.same = on and on.link and on.link:match("item:[^|]+") == link:match("item:[^|]+") or false
	out.own = Enchant(it.ench)
	local function gain(score) return now > 0 and (score / now - 1) * 100 or on and (score > 0 and 501 or 0) or nil end
	out.gain, out.more = gain(with), with - now -- more: in points, so that different slots can be told apart
	local old = on and on.ench and Enchant(on.ench)
	out.old = old
	local fits = old and old.known and (it.two == (on.two or false) or not on.two) and (it.kind == 2) == (on.class == 2)
	if fits and not it.ench and not out.same then out.again, out.moreAgain = gain(bare + EnchantScore(on.ench, w, key, it.speed)), bare + EnchantScore(on.ench, w, key, it.speed) - now end
	-- Like for like: a new thing without an enchant against an enchanted one is told with the same enchant on both.
	out.fair, out.fairMore = out.gain, out.more
	if out.again and out.gain and out.again > out.gain then out.fair, out.fairMore = out.again, out.moreAgain end
	-- Enchants on this very thing: the three best and the cheap one.
	local all, show = Enchants(char, it, w, key), {}
	for i, e in ipairs(all) do
		if i <= 3 or e.cheap or e.id == it.ench then
			e.gain, e.on = gain(bare + e.score), it.ench == e.id
			show[#show + 1] = e
		end
	end
	out.enchants = show
	out.proc = ns.Proc(it.id)
	-- What the white hits come to, with your attack power of this moment.
	if key == "dps" and (w.dps or 0) > 0 and it.stats.dps and (w.ap or 0) > 0 then
		local ok, base, up, down = pcall(UnitAttackPower, "player")
		if on and on.stats and on.stats.dps and ok and base and not ns.Hidden(base) and not ns.Hidden(up) and not ns.Hidden(down) then
			local ap = base + up + down
			local bareap = ap + AttackPower(char, it.stats) - AttackPower(char, on.stats) - (old and AttackPower(char, old.stats) or 0)
			local function hit(id)
				local e = Enchant(id)
				return it.stats.dps + (out.proc and out.proc.stats.dps or 0) + EnchantDps(id, it.speed) + (bareap + (e and AttackPower(char, e.stats) or 0)) / 14
			end
			local mine = ns.Proc(on.id)
			out.hitNow = on.stats.dps + (mine and mine.stats.dps or 0) + EnchantDps(on.ench, on.speed or Speed(on.id)) + ap / 14
			out.hitNew = hit(it.ench)
			if out.again then out.hitAgain = hit(on.ench) end
		end
	end
	return out
end

-- All that is worn, in points.
function ns.WornTotal(char)
	local w, sum = ns.Weights(char, char.level), 0
	for at, on in pairs(char.worn) do sum = sum + WornScore(on, w, at == 16 and "dps" or at == 17 and on.class == 2 and "odps" or at == 18 and "rdps" or nil) end
	return sum
end

---------------------------------------------------------------
-- All weapons of a level side by side
---------------------------------------------------------------
-- hand: "dps", "odps" or "rdps"
function ns.WeaponTable(char, hand)
	local level, class = ns.Level(char), ns.CLASSES[char.class]
	local w, style = ns.Weights(char, level), ns.Style(char)
	local only = ns.OnlyWeapon(ns.Build(char), ns.Level(char))
	local two = hand == "dps" and style == "2h"
	local slots = hand == "rdps" and { 15 } or hand == "odps" and { 13, 22 } or two and { 17 } or { 13, 21 }
	local need = hand == "dps" and only.main or hand == "odps" and only.off
	local mine = char.worn[ENCHKEY[hand]]
	local now = WornScore(mine, w, hand)
	if two then now = now + WornScore(char.worn[17], w, "odps") end
	local out = {}
	for _, slot in ipairs(slots) do
		for _, item in ipairs(Gear(slot)) do
			if item.level <= level and item.level >= level - 15 and (item.mask == 0 or bit.band(item.mask, class.mask) ~= 0) and class.weapons[item.sub] and (not need or item.sub == need) then
				local score = ItemScore(item, w, hand)
				if score > 0 then
					local e = ns.WithEnchant(char, item, w, hand)
					out[#out + 1] = { item = item, score = score, with = e and score + e.score or score, ench = e, proc = ns.Proc(item.id) }
				end
			end
		end
	end
	table.sort(out, function(a, b) if a.with ~= b.with then return a.with > b.with end return a.item.id < b.item.id end)
	for i = #out, 31, -1 do out[i] = nil end
	for _, c in ipairs(out) do
		local id = c.item.id
		c.bare = now > 0 and (c.score / now - 1) * 100 or nil
		c.share = c.score / out[1].score * 100
		c.shareWith = c.with / out[1].with * 100
		c.gain = now > 0 and (c.with / now - 1) * 100 or nil
		local price, listed = ns.Price(id)
		c.price, c.listed = price, listed
		if ns.Have(char, id) > 0 then c.why, c.good = "you have it", true
		elseif char.skills and not char.skills[c.item.sub] then c.why = "learn first"
		elseif ns.Free(id) == false then c.why = "asks for a profession"
		elseif ns.HasPrices() and not listed then c.why = "not for sale now"
		else c.good = true end
	end
	return out, mine, now, w
end

-- Whether a build has a use for that hand's weapons.
function ns.WeaponHands(char)
	local style, w = ns.Style(char), ns.Weights(char, ns.Level(char))
	local out = { { "dps", style == "2h" and "Two-hander" or "Main hand" } }
	if style == "dual" then out[2] = { "odps", "Off hand" } end
	if (w.rdps or 0) > 0 then out[#out + 1] = { "rdps", CASTER[ns.Build(char).role] and "Wand" or "Ranged" } end
	return out
end
