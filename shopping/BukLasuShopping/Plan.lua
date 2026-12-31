-- The list itself: what this character should have at its level, what of that it has, and what the rest costs.
local _, ns = ...

local NAMES = { [1] = "Head", [2] = "Neck", [3] = "Shoulder", [5] = "Chest", [6] = "Belt", [7] = "Legs", [8] = "Boots", [9] = "Wrists",
	[10] = "Gloves", [11] = "Ring", [12] = "Trinket", [16] = "Cloak" }
local ORDER = { 5, 7, 1, 3, 10, 8, 9, 6, 16, 2, 11 }
local WORN = { [16] = 15 } -- where a cloak is worn; the rest have the same number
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
	parsed[slot] = out
	ns.GEAR[slot] = nil -- the text is not needed any more
	return out
end
ns.Gear = Gear

-- What the stats of a build are worth at a level.
function ns.Weights(char, level)
	local build = ns.Build(char)
	if level >= 60 then return build.max end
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
	if s and speed and speed > 0 and weights[s[1]] then sum = math.max(-0.6, math.min(0.6, speed - weights[s[2]])) * weights[s[1]] end
	for k, v in pairs(stats or {}) do
		sum = sum + v * (k == "dps" and (weights[dps or "dps"] or 0) or weights[k] or 0)
	end
	return sum
end

local function Usable(char, class, item, level)
	if item.level > level then return false end
	if item.mask > 0 and bit.band(item.mask, class.mask) == 0 then return false end
	if item.class == 2 then
		if not class.weapons[item.sub] then return false end
		return not char.skills or char.skills[item.sub] or false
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
local function Choose(char, slots, level, weights, dps, now, mode, filter)
	local class = ns.CLASSES[char.class]
	local list, tsm = {}, ns.HasTSM()
	local limit = ns.Limit(level)
	for _, slot in ipairs(slots) do
		for _, item in ipairs(Gear(slot)) do
			if Usable(char, class, item, level) and not char.hide[item.id] and (not filter or filter(item)) then
				local score = Score(item.stats, weights, dps, item.speed)
				local gain = score - now
				if gain > 0 and gain >= now * 0.05 then
					local own = ns.Have(char, item.id) + ns.Bought(char, item.id) > 0
					local price, listed = ns.Price(item.id)
					if own or listed or not tsm then
						list[#list + 1] = { item = item, gain = gain, score = score, own = own, price = price, pay = own and 0 or price or 0 }
					end
				end
			end
		end
	end
	if #list == 0 then return list end
	if mode == "eco" then
		local cheap = {}
		for _, c in ipairs(list) do if c.pay <= limit then cheap[#cheap + 1] = c end end
		list = cheap
		for _, c in ipairs(list) do c.worth = c.gain / (c.pay + limit * 0.25) end
	else
		for _, c in ipairs(list) do c.worth = c.gain end
	end
	table.sort(list, function(a, b)
		if a.worth ~= b.worth then return a.worth > b.worth end
		if a.pay ~= b.pay then return a.pay < b.pay end
		return a.item.id < b.item.id
	end)
	-- Only what asks for no profession; the best eight of those.
	local out = {}
	for _, c in ipairs(list) do
		if ns.Free(c.item.id) then
			out[#out + 1] = c
			if #out == 8 then break end
		end
	end
	return out
end

local function GearRow(char, key, label, list, now, wear, base)
	local at = (char.pick[key] or 1)
	if at > #list then at = 1 end
	local c = list[at]
	if not c then return end
	local item = c.item
	local have, coming = ns.Have(char, item.id), ns.Bought(char, item.id)
	local better = now > 0 and ("+%d%%"):format(c.gain / math.max(now, 1) * 100 + 0.5) or "empty slot"
	if now > 0 and c.gain / now > 5 then better = "far better" end
	return { kind = "gear", key = key, slot = label, id = item.id, name = item.name, icon = item.icon, q = item.q, need = 1, have = math.min(1, have),
		coming = math.min(1, coming), price = c.price, at = at, of = #list, item = item, wear = wear, section = base,
		note = ("%s   |cff7fe07f%s|r%s%s"):format(label, better, item.stats.dps and ("   %.1f dps, speed %.1f"):format(item.stats.dps, item.speed) or "",
			wear and wear.enchanted and "   |cffffb060worn one is enchanted|r" or "") }
end

-- Builds whose best skills only work with a dagger (15): Mutilate with two, Ambush and Backstab in the main hand.
local ONLY = { assassination = { main = 15, off = 15 }, subtlety = { main = 15 } }

local function AddGear(plan, char, level, mode)
	local build, style = ns.Build(char), ns.Style(char)
	local w = ns.Weights(char, level)
	local worn = char.worn
	local class = ns.CLASSES[char.class]
	local function value(slot, dps) return worn[slot] and Score(worn[slot].stats, w, dps, dps and Speed(worn[slot].id)) or 0 end
	local function add(section, ...)
		local row = GearRow(char, ...)
		if row then row.section = section plan.rows[#plan.rows + 1] = row end
		return row
	end

	if style == "dual" and level < (class.dual > 0 and class.dual or 61) then style = "2h" end
	local main = value(16, "dps")
	local weapon
	if style == "2h" then
		local now = main + value(17, "odps")
		weapon = add("weapon", "2h", "Two-hander", Choose(char, { 17 }, level, w, "dps", now, mode), now, worn[16])
	else
		if worn[16] and worn[16].two then main = main * 0.6 end -- one two-hander stands for both hands
		local only = ONLY[build.id] or {}
		if only.main and worn[16] and worn[16].sub ~= only.main then main = main * 0.6 end
		weapon = add("weapon", "main", "Main hand", Choose(char, { 13, 21 }, level, w, "dps", main, mode, only.main and function(i) return i.sub == only.main end), main, worn[16])
		local slots = style == "dual" and { 13, 22 } or style == "shield" and { 14 } or { 23 }
		local label = style == "dual" and "Off hand" or style == "shield" and "Shield" or "Held in off hand"
		local now = value(17, "odps")
		add("weapon", "off", label, Choose(char, slots, level, w, "odps", now, mode, function(i) return (not weapon or i.id ~= weapon.id) and (not only.off or i.sub == only.off) end), now, worn[17])
	end
	if (w.rdps or 0) > 0 then
		local now = value(18, "rdps")
		add("weapon", "ranged", CASTER[build.role] and "Wand" or "Ranged", Choose(char, { 15 }, level, w, "rdps", now, mode), now, worn[18])
	end
	for _, slot in ipairs(ORDER) do
		local at = WORN[slot] or slot
		local now, on = value(at), worn[at]
		if slot == 11 then -- the weaker of two rings
			local other = value(12)
			if other < now then now, on = other, worn[12] end
		end
		add("armor", "s" .. slot, NAMES[slot], Choose(char, { slot }, level, w, nil, now, mode), now, on)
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
					if (own or listed or not ns.HasTSM()) and ns.Free(id) then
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
					need = want, have = have, coming = coming, price = price, dear = dear, away = ns.HasTSM() and not listed,
					note = ("%s   |cffb8b2a4%s|r"):format(s.name, step[6]) }
			end
			local _, sold = ns.Price(soon and soon[2] or 0)
			if soon and (sold or not ns.HasTSM()) and want > 0 and not char.hide[s.key] and ns.Free(soon[2]) then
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
local PLACES = { { 17, 16, "Weapon" }, { 13, 16, "Weapon" }, { 14, 17, "Shield" }, { 5, 5, "Chest" }, { 9, 9, "Wrists" }, { 10, 10, "Gloves" }, { 8, 8, "Boots" }, { 16, 15, "Cloak" }, { 2, 2, "Neck" } }

local function AddEnchants(plan, char, level, mode)
	local list = ns.ENCHANT_PLAN[ns.Build(char).role]
	local style = ns.Style(char)
	local left = {} -- materials already set aside for the row above
	local gear = {}
	for _, row in ipairs(plan.rows) do if row.kind == "gear" then gear[row.key] = row end end
	for _, p in ipairs(PLACES) do
		local slot, at, label = p[1], p[2], p[3]
		local fits = not (slot == 17 and style ~= "2h" or slot == 13 and style == "2h" or slot == 14 and style ~= "shield")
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
						if ns.HasTSM() and not listed and (left[id] or ns.HaveMat(char, id) + ns.Bought(char, id)) < m[2] then all = false end
					end
					if all then best = e[3] end
				end
			end
			return best
		end
		local best = find(mode) or mode == "max" and find("eco") or nil
		local new = gear[slot == 17 and "2h" or slot == 13 and "main" or slot == 14 and "off" or "s" .. slot]
		if best and not char.hide[key] and (worn or new) then
			local e = ns.ENCHANTS[best]
			-- A better item is on the list: its enchant waits for it.
			local done = not new and worn and worn.enchanted
			local row = { kind = "enchant", section = "enchant", key = key, spell = best, name = e.name, icon = e.icon, q = 2, need = 1, have = done and 1 or 0, coming = 0,
				mats = {}, skill = e.skill, note = ("%s   |cffb8b2a4on %s|r"):format(label, new and new.name or worn and worn.name or "?") }
			if not done then
				for _, m in ipairs(e.mats) do
					local id, n = m[1], m[2]
					left[id] = left[id] or (ns.HaveMat(char, id) + ns.Bought(char, id))
					local use = math.min(left[id], n)
					left[id] = left[id] - use
					local price, listed, vendor = ns.Price(id)
					local info = ns.MATS[id]
					row.mats[#row.mats + 1] = { kind = "mat", section = "enchant", key = key .. id, id = id, name = info[1], icon = info[2], q = info[3], need = n, have = use, coming = 0,
						price = price, vendor = vendor, away = ns.HasTSM() and not listed, parent = row, note = vendor and "sold by vendors" or "for " .. label:lower() }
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
local function Skipped(char, row) return char.skip and char.skip[SkipKey(row)] or false end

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
		elseif not row.ready then char.skip[SkipKey(row)] = not on or nil end
	end
end

function ns.ToggleRow(row)
	SetWanted(ns.Who(), { row }, row.skip or row.part or false)
	ns.Changed()
end

-- How many lines of a part are ticked, and how many could be.
function ns.Wanted(section)
	local on, all = 0, 0
	for _, row in ipairs(ns.GetPlan(ns.Who()).rows) do
		if row.section == section and row.kind ~= "enchant" and not row.ready and not (row.parent and row.parent.ready) then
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

function ns.Hide(row)
	ns.Who().hide[row.kind == "gear" and row.id or row.kind == "mat" and row.parent.key or row.key:gsub("^soon", "")] = true
	ns.Changed()
end
