-- The best things for every place on the body from everywhere in the game: dungeons, raids, quests, professions, vendors, reputations, honor and the auction house.
local _, ns = ...

-- The kinds of places, in the order of their buttons.
ns.KINDS = { { "ah", "Auction" }, { "q", "Quests" }, { "d", "Dungeons" }, { "R", "Raids" }, { "c", "Crafted" }, { "v", "Vendors" }, { "r", "Reputation" }, { "p", "Honor" }, { "o", "Rare mobs" } }
local KIND = { q = "q", d = "d", R = "R", c = "c", v = "v", r = "r", p = "p", o = "o", w = "o", u = "o" }
local STANDING = { [3] = "Neutral", [4] = "Friendly", [5] = "Honored", [6] = "Revered", [7] = "Exalted", [8] = "Exalted" }

local parsed = {}
ns.LootParsed = parsed
local function Loot(slot)
	if parsed[slot] then return parsed[slot] end
	local out = {}
	for line in (ns.LOOT[slot] or ""):gmatch("[^\n]+") do
		local id, name, icon, q, level, class, sub, mask, armor, dps, speed, from, stats =
			line:match("^(%d+)|(.-)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|(%d+)|([%d.]+)|([%d.]+)|([%d.]+)|(.-)|(.*)$")
		if id then
			local st = {}
			for k, v in stats:gmatch("([%w_]+)=([%-%d.]+)") do st[k] = tonumber(v) end
			if armor ~= "0" then st.ar = tonumber(armor) end
			if dps ~= "0" then st.dps = tonumber(dps) end
			out[#out + 1] = { id = tonumber(id), name = name, icon = tonumber(icon), q = tonumber(q), level = tonumber(level), class = tonumber(class),
				sub = tonumber(sub), mask = tonumber(mask), speed = tonumber(speed), code = from, stats = st }
		end
	end
	if slot == 17 then for _, i in ipairs(out) do i.slot2h = true end end
	parsed[slot] = out
	ns.LOOT[slot] = nil
	return out
end

ns.Loot = Loot

local function Side(char)
	if char == ns.Me() then
		local side = UnitFactionGroup and UnitFactionGroup("player")
		char.side = side == "Alliance" and 1 or side == "Horde" and 2 or char.side
	end
	if char.look then local race = ns.Race(char) if race then return ns.RaceSide(race) end end
	return char.side or char ~= ns.Me() and ns.Me() and ns.Side(ns.Me()) or nil -- a class only looked at is taken to be of your own faction
end
ns.Side = Side

-- Where a thing is, read once: { kind, place, who, chance, side, level } for each way to it.
local function From(item)
	if item.from then return item.from end
	local out = {}
	item.from = out
	if not item.code then
		out[1] = { kind = "ah", place = "Auction house", craft = item.craft }
		return out
	end
	if ns.TRADE[item.id] then out[1] = { kind = "ah", place = "Auction house", craft = item.code:sub(1, 1) == "c", also = true } end -- it drops, and it is sold
	for code in item.code:gmatch("[^;]+") do
		local k, a = code:sub(1, 1), {}
		for v in (code:sub(2) .. "."):gmatch("([%d]*)%.") do a[#a + 1] = tonumber(v) or 0 end
		local W = function(n) return ns.WHERE[n or 0] end
		local f = { kind = KIND[k], code = k }
		if k == "q" then f.who, f.place, f.side, f.level = W(a[1]), W(a[2]), a[3], a[4]
		elseif k == "d" or k == "R" or k == "o" then f.place, f.who, f.chance = W(a[1]), W(a[2]), a[3]
		elseif k == "v" then f.who, f.place, f.side = W(a[1]), W(a[2]), a[3]
		elseif k == "r" then f.place, f.who, f.side = W(a[1]), STANDING[a[2]], a[3]
		elseif k == "c" then f.place, f.level = W(a[1]), a[2]
		elseif k == "p" then f.place, f.level = "Honor", a[1]
		elseif k == "u" then f.place = "Not found by anyone yet"
		else f.place = "Drops anywhere" end
		out[#out + 1] = f
	end
	return out
end

-- The first way that is open to this character with these sources.
local function Way(char, item, off)
	local side = Side(char)
	if ns.LATER[item.id] and not select(2, ns.Price(item.id)) then return end -- its recipe waits in a raid that is not open yet
	for _, f in ipairs(From(item)) do
		if not (off and off[f.kind]) and not (side and (f.side or 0) > 0 and f.side ~= side) then return f end
	end
end

function ns.WayText(f, short)
	if f.kind == "ah" then return f.craft and "Auction house, or made by a player" or "Auction house" end
	if f.kind == "q" then return "Quest: " .. (f.who or "?") .. (f.place and not short and " (" .. f.place .. ")" or "") end
	if f.kind == "c" then return f.place .. ((f.level or 0) > 1 and " " .. f.level or "") .. ", for yourself" end
	if f.kind == "r" then return f.place .. (f.who and ": " .. f.who or "") end
	if f.kind == "p" then return "Honor reward" .. ((f.level or 0) > 0 and ", rank " .. f.level or "") end
	if f.kind == "v" then return "Sold by " .. (f.who or "?") .. (f.place and " (" .. f.place .. ")" or "") end
	if f.code == "w" or f.code == "u" then return f.place end
	local who = f.who == "Trash" and "any enemy" or f.who
	return (f.place or "World") .. (who and ": " .. who or "") .. ((f.chance or 0) > 0 and (" %d%%"):format(f.chance) or "")
end

---------------------------------------------------------------
-- What a thing is worth
---------------------------------------------------------------
-- At 60 every serious thing was put into the best whole set, with its set bonus: damage a second against that set.
local sims = {}
local HANDS = { ["2h"] = true, main = true, off = true }
-- The launcher on the computer adds what this very character wears: its damage now, the damage of the whole set, and every worn thing put into it.
function ns.Own(char)
	local o = ns.OWN and char.key and ns.OWN[char.key]
	local b = o and o.builds[ns.Build(char).id]
	if b and b.full then return b, o end
end
local function All(char) return ns.SIM60 and ns.SIM60[ns.Build(char).id] or nil end
-- Percents are of what you do now, or without the launcher of what the best set does.
local function Base(char)
	local own, all = ns.Own(char), All(char)
	return own and own.base or all and all.base
end
local function Sim(char, key, style)
	local all = All(char)
	if not all then return end
	-- The weapons were tried in every way to hold them: the build's usual one, and the others under "alt".
	local from = HANDS[key] and style ~= all.style and (all.alt and all.alt[style] or {}) or all
	if not from[key] then return end
	local own = ns.Own(char)
	local mark = (own and char.key or "") .. ns.Build(char).id .. key .. (HANDS[key] and style or "")
	local s = sims[mark]
	if not s then
		s = { base = Base(char), unit = all.unit, pair = from.pair or 0 }
		for id, v in from[key]:gmatch("(%d+):(%-?[%d.]+)") do s[tonumber(id)] = tonumber(v) end
		if own and own.worn[key] and not (HANDS[key] and style ~= all.style) then
			for id, v in own.worn[key]:gmatch("(%d+):(%-?[%d.]+)") do if s[tonumber(id)] == nil then s[tonumber(id)] = tonumber(v) end end
		end
		sims[mark] = s
	end
	return s
end

local guides = {}
function ns.InGuides(char, id)
	local mark = char.class .. ":" .. ns.Build(char).id
	local g = guides[mark]
	if not g then
		g = {}
		for v in (ns.GUIDEBIS and ns.GUIDEBIS[mark] or ""):gmatch("%d+") do g[tonumber(v)] = true end
		guides[mark] = g
	end
	return g[id] or false
end

local RELIC = { PALADIN = 7, DRUID = 8, SHAMAN = 9 }
-- Every place on the body for this build: { key, name, slots of the lists, where it is worn, weight of the damage, only }
function ns.Body(char, level)
	local build, style = ns.Build(char), ns.Style(char)
	local class = ns.CLASSES[char.class]
	if style == "dual" and level < (class.dual > 0 and class.dual or 61) then style = "2h" end
	local only = ns.OnlyWeapon(build, level)
	local out = {}
	if style == "2h" then out[1] = { "2h", "Two-hander", { 17 }, 16, "dps" }
	else
		out[1] = { "main", "Main hand", { 13, 21 }, 16, "dps", only.main }
		if style == "dual" then out[2] = { "off", "Off hand", { 13, 22 }, 17, "odps", only.off }
		else out[2] = { "off", style == "shield" and "Shield" or "Off hand", { style == "shield" and 14 or 23 }, 17 } end
	end
	if RELIC[char.class] then out[#out + 1] = { "ranged", char.class == "PALADIN" and "Libram" or char.class == "DRUID" and "Idol" or "Totem", { 28 }, 18, nil, RELIC[char.class] }
	else out[#out + 1] = { "ranged", (char.class == "MAGE" or char.class == "PRIEST" or char.class == "WARLOCK") and "Wand" or "Ranged", { 15 }, 18, "rdps" } end
	for _, s in ipairs({ { 1, "Head" }, { 2, "Neck" }, { 3, "Shoulder" }, { 16, "Cloak", 15 }, { 5, "Chest" }, { 9, "Wrists" }, { 10, "Gloves" }, { 6, "Belt" }, { 7, "Legs" }, { 8, "Boots" }, { 11, "Ring", 11, 12 }, { 12, "Trinket", 13, 14 } }) do
		out[#out + 1] = { "s" .. s[1], s[2], { s[1] }, s[3] or s[1], other = s[4] }
	end
	return out
end

local function Fits(char, class, item, level, only)
	if item.level > level or item.mask > 0 and bit.band(item.mask, class.mask) == 0 then return false end
	if only and item.sub ~= only then return false end
	if item.class == 2 then return class.weapons[item.sub] and true or false end
	if item.sub == 0 or only then return true end
	local from = class.armor[item.sub]
	return from ~= nil and level >= from
end

local cache, cached = {}, 0

-- Every thing for one place, the best first: { item, value, share, sim, guide, way, own, gain }
function ns.BestList(char, spot, level, off, total)
	local build, class, w = ns.Build(char), ns.CLASSES[char.class], ns.Weights(char, level)
	local key, dps = spot[1], spot[5]
	local sim = level >= 60 and Sim(char, key, ns.Style(char)) or nil
	local worn, twin = char.worn[spot[4]], spot.other and char.worn[spot.other]
	local mark = table.concat({ char.class, build.id, ns.Style(char), key, level, ns.Own(char) and char.key or "" }, "|")
	local all = cache[mark]
	if not all then
		all = {}
		local sum, n = 0, 0
		for _, slot in ipairs(spot[3]) do
			for part = 1, 2 do
				for _, item in ipairs(part == 1 and ns.Gear(slot) or Loot(slot)) do
					if (part == 2 or not ns.TRADE[item.id]) and Fits(char, class, item, level, spot[6]) then
						local score = ns.ItemScore(item, w, dps)
						local s, g = sim and sim[item.id], ns.InGuides(char, item.id)
						if score > 0 or s or g and level >= 55 then
							all[#all + 1] = { item = item, score = score, sim = s, guide = level >= 55 and g }
							if s then sum = sum + s - score * sim.unit n = n + 1 end
						end
					end
				end
			end
		end
		all.shift = n > 0 and sum / n or 0
		-- What the simulator was not asked about is told from its stats, in the same measure and never above what was simulated.
		local top = -math.huge
		for _, c in ipairs(all) do if c.sim then top = math.max(top, c.sim) end end
		for _, c in ipairs(all) do c.value = sim and (c.sim or math.min(top - 0.1, all.shift + c.score * sim.unit)) or c.score end
		table.sort(all, function(a, b)
			if a.value ~= b.value then return a.value > b.value end
			if (a.guide or false) ~= (b.guide or false) then return a.guide end
			return a.item.id < b.item.id
		end)
		if cached >= 40 then cache, cached = {}, 0 end -- two or three characters and levels are plenty
		cache[mark] = all
		cached = cached + 1
	end
	-- What you wear now, in the same measure; without its enchant, as the new one can have it too.
	local function Worth(on)
		if not on then return end
		for _, c in ipairs(all) do if c.item.id == on.id then return c.value end end
		if not on.stats then return end
		local score = ns.ItemScore(on, w, dps)
		return sim and all.shift + score * sim.unit or score
	end
	local none = sim and all.shift or 0 -- an empty place
	local now, now2 = Worth(worn) or none, spot.other and (Worth(twin) or none) or nil
	-- One two-hander stands for both hands.
	if not sim and key == "2h" and char.worn[17] then now = now + ns.ItemScore(char.worn[17], w, "odps")
	elseif not sim and key == "main" and worn and worn.two then now = now * 0.6 end
	local out, names = { sim = sim and true, now = now, now2 = now2, worn = worn, twin = twin }, {}
	for _, c in ipairs(all) do
		local way = Way(char, c.item, off)
		local mine = worn and worn.id == c.item.id or twin and twin.id == c.item.id
		if (way or mine) and not names[c.item.name .. c.value] then
			names[c.item.name .. c.value] = true
			out[#out + 1] = { item = c.item, value = c.value, score = c.score, sim = c.sim, guide = c.guide, way = way or From(c.item)[1], mine = mine, own = mine or ns.Have(char, c.item.id) > 0 }
		end
	end
	-- In percent of everything: at 60 of the whole damage, before that of what all your gear is worth together.
	function out.Gain(c, against) return (c.value - against) / math.max(1, sim and sim.base or total or 1) * 100 end
	return out
end

-- What the whole set brings on its own, from the simulator: percent of all damage and how many pieces were worn there.
function ns.SetBonus(char, name)
	if not name then return end
	local all = ns.Level(char) >= 60 and ns.SIM60[ns.Build(char).id]
	if all and all.set and all.set[1] == name then return all.set[2], all.set[3] end
end

-- What all the gear together is worth: what you wear, or for a class only looked at the best there is.
local function Total(char, level, off)
	local sum = 0
	for _, spot in ipairs(ns.Body(char, level)) do
		local list = ns.BestList(char, spot, level, off)
		sum = sum + (next(char.worn) and list.now + (list.now2 or 0) or list[1] and list[1].value * (spot.other and 2 or 1) or 0)
	end
	return sum
end

---------------------------------------------------------------
-- Enchants, and weapons held in another way than now
---------------------------------------------------------------
local LOC = { [14] = "INVTYPE_SHIELD", [23] = "INVTYPE_HOLDABLE" }
-- What an enchant adds, in the same measure as the values of the list; id: that one, otherwise the best for this thing. Also its name.
local function Ench(char, spot, item, list, id)
	local w, key = ns.Weights(char, ns.Level(char)), spot[5]
	local speed = (item.speed or 0) > 0 and item.speed or nil
	list.ench = list.ench or {}
	local mark = (item.class == 2 and item.id or "all") .. ":" .. (id or "best")
	local e = list.ench[mark]
	if e == nil then
		e = false
		local all = ns.Enchants(char, { kind = item.class == 2 and 2 or 4, at = spot[4], two = item.slot2h or item.two, sub = item.sub, speed = speed, loc = LOC[spot[3][1]] }, w, key)
		for _, x in ipairs(all) do if not id or x.id == id then e = x break end end
		if id and not e then
			local score, known = ns.EnchantScore(id, w, key, speed), ns.Enchant(id)
			if score > 0 then e = { score = score, name = known and known.name } end
		end
		list.ench[mark] = e
	end
	if not e then return 0 end
	if list.sim then
		local all = All(char)
		return e.sim and e.sim / 100 * all.base or e.score * all.unit, e.name
	end
	return e.score, e.name
end

local function As(char, style) return setmetatable({ style = style }, { __index = char }) end
function ns.HeldStyle(char)
	local a, b = char.worn[16], char.worn[17]
	if not a then return end
	if a.two then return "2h" end
	return b and (b.class == 2 and "dual" or b.sub == 6 and "shield") or "off"
end

-- Everything in both hands now, in the measure of the lists of this build, without and with its enchants; nil when it cannot be told.
local function Held(char, level, off, total, sim)
	local style = ns.HeldStyle(char)
	if not style then return end
	local as, sum, plus, pair = As(char, style), 0, 0, 0
	local own = level >= 60 and sim and ns.Own(char)
	local kinds = ns.Build(char).hands
	local ok
	for _, h in ipairs(kinds) do if h == style then ok = true end end
	if not ok then return end
	for _, spot in ipairs(ns.Body(as, level)) do
		if HANDS[spot[1]] then
			local list = ns.BestList(as, spot, level, off, total)
			if (list.sim or false) ~= (sim or false) then return end
			sum = sum + list.now
			local on = char.worn[spot[4]]
			if on and on.ench then plus = plus + Ench(as, spot, on, list, on.ench) end
			local s = level >= 60 and spot[1] ~= "2h" and Sim(char, spot[1], style)
			if s then pair = s.pair end
		end
	end
	if own and own.held then return own.held, plus end -- tried by the launcher just as they are held
	return sum - (sim and pair or 0), plus
end

-- On the shopping list the two hands are told together with what the other line really shows.
local shopPair = {}
function ns.ShopPair(char, key, id)
	local mark = (char.key or char.name or "") .. ns.Build(char).id .. ns.Style(char)
	if not key then return end
	local p = shopPair[mark] or {}
	shopPair[mark] = p
	if p[key] ~= id then
		p[key] = id
		ns.ForgetHand(key == "main" and "off" or "main")
	end
end
local SHOP = { shop = true, q = true, d = true, R = true, c = true, v = true, r = true, p = true, o = true }
function ns.ShopPicked(char, key)
	local p = shopPair[(char.key or char.name or "") .. ns.Build(char).id .. ns.Style(char)]
	return p and p[key]
end

-- The list of a place, told against what is really held: a one-hander together with the best off hand against a two-hander, and the other way round.
local function Listed(char, spot, level, off, total)
	local list = ns.BestList(char, spot, level, off, total)
	local worn, twin = list.worn, list.twin
	list.plus = worn and worn.ench and Ench(char, spot, worn, list, worn.ench) or 0
	list.plus2 = twin and twin.ench and Ench(char, spot, twin, list, twin.ench) or 0
	if HANDS[spot[1]] and list[1] then
		local style = ns.HeldStyle(char)
		local own = level >= 60 and list.sim and ns.Own(char)
		if style and (style ~= ns.Style(char) or own and own.held and style ~= All(char).style) then
			local now, plus = Held(char, level, off, total, list.sim)
			if now then
				list.now, list.plus, list.both = now, plus, true
				if spot[1] ~= "2h" then
					local s = level >= 60 and Sim(char, spot[1], ns.Style(char))
					for _, other in ipairs(ns.Body(char, level)) do
						if HANDS[other[1]] and other[1] ~= spot[1] then
							local more = ns.BestList(char, other, level, off, total)
							local c = more[1]
							if c and spot[1] == "main" and list[1].item.name == c.item.name then c = more[2] or c end
							if off and off.shop and ns.HasPrices() then -- on the shopping list: with one that can be bought now
								for _, o in ipairs(more) do if o.own or select(2, ns.Price(o.item.id)) then c = o break end end
							end
							local p = off and off.shop and ns.ShopPicked(char, other[1])
							if p then
								for _, o in ipairs(more) do if o.item.id == p then c = o end end
							end
							if c then
								list.partner = c
								list.now = now - c.value + (list.sim and s and s.pair or 0)
								list.plus = plus - Ench(char, other, c.item, more)
								list.partnerEnch = select(2, Ench(char, other, c.item, more))
							end
						end
					end
				end
			end
		end
	end
	-- How much better a thing is, in percent; bare: both without enchants, otherwise the new one with the best and yours as it is.
	function list.Better(c, now, plus, bare)
		local more = 0
		if not bare then more = Ench(char, spot, c.item, list) - (plus or 0) end
		return list.Gain({ value = c.value + more }, now)
	end
	list.key = spot[1]
	function list.BestEnch(c) return select(2, Ench(char, spot, c.item, list)) end
	return list
end

-- Two things in one, for telling a pair against a two-hander.
function ns.Merge(a, b)
	if not a or not b then return a or b end
	local st = {}
	for _, x in ipairs({ a, b }) do for k, v in pairs(x.stats or {}) do st[k] = (st[k] or 0) + v end end
	st.dps = a.stats and a.stats.dps
	return { id = a.id, class = a.class, sub = a.sub, link = a.link, name = a.name, icon = a.icon, q = a.q, stats = st, speed = a.speed, ench = a.ench, second = b }
end

-- One thing of the shopping list in the same measure as on the page with the best gear: its list, itself there, what is worn and what that enchant is worth.
local worths, worthOf
function ns.ForgetWorth() worths = nil end
function ns.ForgetHand(key) if worths then worths[key] = nil end end
function ns.Worth(char, key, at, id)
	local level = ns.Level(char)
	local mark = tostring(char) .. level .. ns.Build(char).id .. ns.Style(char)
	if not worths or worthOf ~= mark then worths, worthOf = {}, mark end
	key = key:gsub("b$", "")
	local w = worths[key]
	if w == nil then
		w = false
		local total = Total(char, level, SHOP)
		for _, spot in ipairs(ns.Body(char, level)) do
			if spot[1] == key then
				local list = Listed(char, spot, level, SHOP, total)
				w = { list = list, spot = spot, by = {} }
				for _, c in ipairs(list) do w.by[c.item.id] = c end
			end
		end
		worths[key] = w
	end
	local c = w and w.by[id]
	if not c then return end
	local second = w.spot.other and at == w.spot.other or false
	return w.list, c, second and w.list.now2 or w.list.now, second and w.list.plus2 or w.list.plus, second
end

-- For the window of any item: percent of all damage, when the simulator tried this very thing.
function ns.SimGain(char, id)
	if ns.Level(char) < 60 or not ns.SIM60[ns.Build(char).id] then return end
	for _, spot in ipairs(ns.Body(char, 60)) do
		local list, c, now, plus = ns.Worth(char, spot[1], spot[4], id)
		if list and list.sim and c.sim then
			if list.now2 and list.now2 < now then now, plus = list.now2, list.plus2 end
			return list.Better(c, now, plus, true)
		end
	end
end

-- A thing as a column of the window: with its partner when two weapons are counted together, the main hand first.
-- Gives the item, the enchants in the same order (false: none) and the prices.
function ns.Together(list, c)
	local a, b = c.item, list and list.partner and list.partner.item
	local ea, eb = list and list.BestEnch and list.BestEnch(c) or false, b and list.partnerEnch or false
	if b and list.key == "off" then a, b, ea, eb = b, a, eb, ea end
	local function price(i) local p = not i.code and ns.Price(i.id) return p and ns.Money(p) or nil end
	local pa, pb = price(a), b and price(b)
	return b and ns.Merge(a, b) or a, { ea, eb }, pa and pb and pa .. " + " .. pb or pa or pb or nil
end

-- Every answer at once, for the window next to a list: with enchants, without, and with the whole set.
function ns.Answers(char, list, c, now, plus, second, foot)
	local heads = {}
	local ench = list.BestEnch(c)
	local both = list.partner and list.partnerEnch and ench and "best enchants on both" or ench and "with " .. ench or nil
	heads[1] = { (list.sim and "Your whole damage" or "All your gear together") .. (both and ", " .. both or ""), list.Better(c, now, plus), true }
	if ench or (plus or 0) > 0 then heads[2] = { "Both without enchants", list.Better(c, now, plus, true), true } end
	local name = ns.SetName(c.item.id)
	local bonus, n = ns.SetBonus(char, name)
	if bonus then foot[#foot + 1] = { ("Counted in the whole set: with %d pieces on, whose bonus is about %+.1f%% damage."):format(n, bonus), 0.55, 0.85, 0.55 }
	elseif list.sim then foot[#foot + 1] = { "Counted in the whole set of this page, not on its own in what you wear today.", 0.75, 0.73, 0.67 } end
	if list.partner then foot[#foot + 1] = { "Counted as a pair: " .. c.item.name .. " and " .. list.partner.item.name .. " together against what you hold.", 1, 0.82, 0.3 } end
	return heads
end

-- One line for each place on the body, two for rings and trinkets.
function ns.BestSet(char, level, off)
	local out, total = {}, Total(char, level, off)
	for _, spot in ipairs(ns.Body(char, level)) do
		local list = Listed(char, spot, level, off, total)
		if #list > 0 then
			if spot.other then
				-- The best goes against the stronger one you wear, the second against the weaker.
				local a, b = list.now, list.now2
				local wa, wb, pa, pb = list.worn, list.twin, list.plus, list.plus2
				if b > a then a, b, wa, wb, pa, pb = b, a, wb, wa, pb, pa end
				-- The second best is on already: it stays, and the best goes in for the other one.
				if wa and wb and list[2] and list[2].item.id == wa.id and list[1].item.id ~= wb.id then a, b, wa, wb, pa, pb = b, a, wb, wa, pb, pa end
				out[#out + 1] = { key = spot[1] .. "a", spot = spot, name = spot[2] .. " 1", list = list, at = 1, now = a, plus = pa, worn = wa, second = wa == list.twin }
				if list[2] then out[#out + 1] = { key = spot[1] .. "b", spot = spot, name = spot[2] .. " 2", list = list, at = 2, now = b, plus = pb, worn = wb, second = wb == list.twin } end
			else 
				local at = 1 -- never the same weapon in both hands
				if spot[1] == "off" and out[1] and out[1].key == "main" and list[2] and out[1].list[1].item.name == list[1].item.name then at = 2 end
				out[#out + 1] = { key = spot[1], spot = spot, name = spot[2], list = list, at = at, now = list.now, plus = list.plus, worn = list.worn }
			end
		end
	end
	return out
end

-- Every way to hold weapons this build has, with the best there is for each: { style, items, total, share }, and which one wins.
local WAYS = { ["2h"] = "Two-hander", dual = "Two weapons", shield = "One-hander and shield", off = "One-hander and off hand" }
function ns.BestHands(char, level, off)
	local build, class, out = ns.Build(char), ns.CLASSES[char.class], {}
	for _, style in ipairs(build.hands) do
		if style ~= "dual" or class.dual > 0 and level >= class.dual then
			local as = As(char, style)
			local one = { style = style, name = WAYS[style], total = 0 }
			local sim, pair
			for _, spot in ipairs(ns.Body(as, level)) do
				if HANDS[spot[1]] then
					local list = ns.BestList(as, spot, level, off)
					local c = list[1]
					if c and one[1] and one[1].item.name == c.item.name then c = list[2] or c end
					if c then
						one[#one + 1] = c
						one.total = one.total + c.value
						if spot[1] ~= "2h" and level >= 60 then local s = Sim(char, spot[1], style) pair = s and s.pair or pair end
						one.sim, one.first = list.sim, one.first or list
						one.total = one.total + Ench(as, spot, c.item, list)
					end
				end
			end
			one.total = one.total - (one.sim and pair or 0)
			if one[1] then out[#out + 1] = one end
		end
	end
	local top
	for _, o in ipairs(out) do if not top or o.total > top.total then top = o end end
	local whole = top and (top.sim and Base(char)) or 0
	if top and not top.sim then whole = math.max(1, Total(setmetatable({ worn = {} }, { __index = char }), level, off)) end
	if next(char.worn) and top then
		local now, plus = Held(char, level, off, nil, top.sim)
		if now then
			now = now + plus
			local all = top.sim and Base(char) or math.max(1, Total(char, level, off))
			for _, o in ipairs(out) do o.mine = (o.total - now) / all * 100 end
		end
	end
	for _, o in ipairs(out) do o.share = (o.total - top.total) / math.max(1, whole) * 100 o.top, o.all = o == top, math.max(1, whole) end
	table.sort(out, function(a, b) if a.total ~= b.total then return a.total > b.total end return a.style < b.style end)
	return out
end

-- The best of each kind of weapon in one list: { kind, item, share }.
local KINDS = { [0] = "Axe", [1] = "Axe", [4] = "Mace", [5] = "Mace", [6] = "Polearm", [7] = "Sword", [8] = "Sword", [10] = "Staff", [13] = "Fist", [15] = "Dagger" }
function ns.BestKinds(list, all)
	local out, have = {}, {}
	for _, c in ipairs(list) do
		local kind = c.item.class == 2 and KINDS[c.item.sub]
		if kind and not have[kind] then
			have[kind] = true
			out[#out + 1] = { kind = kind, item = c.item, share = all and not list.sim and (c.value - list[1].value) / all * 100 or list.Gain(c, list[1].value) }
		end
	end
	return out
end

-- How good each kind of weapon is for this build at a level, held in the best way for it: [sub] = { percent behind the best, item }.
local worths, kept = {}, 0
function ns.KindsWorth(char, level)
	local mark = table.concat({ char.class, ns.Build(char).id, level, Side(char) or 0, ns.Own(char) and char.key or "" }, "|")
	if worths[mark] then return worths[mark] end
	if kept >= 20 then worths, kept = {}, 0 end
	local out = {}
	worths[mark], kept = out, kept + 1
	for _, way in ipairs(ns.BestHands(char, level)) do
		local as = As(char, way.style)
		for _, spot in ipairs(ns.Body(as, level)) do
			if HANDS[spot[1]] or spot[5] == "rdps" then
				local list = ns.BestList(as, spot, level)
				for _, c in ipairs(list) do
					if c.item.class == 2 then
						local loss = (spot[5] == "rdps" and 0 or way.share) + (c.value - list[1].value) / way.all * 100
						local had = out[c.item.sub]
						if not had or loss > had[1] then out[c.item.sub] = { loss, c.item } end
					end
				end
			end
		end
	end
	return out
end

-- Where to go: every place with what it has for this character, the most worthwhile first.
function ns.BestPlaces(char, level, off)
	local places, by, side = {}, {}, Side(char)
	local total = Total(char, level, off)
	for _, spot in ipairs(ns.Body(char, level)) do
		local list = Listed(char, spot, level, off, total)
		local now = list.now2 and math.min(list.now, list.now2) or list.now
		local took = {}
		for _, c in ipairs(list) do
			if c.value <= now then break end
			for _, f in ipairs(c.own and {} or From(c.item)) do
				if (f.kind == "d" or f.kind == "R" or f.kind == "q" or f.kind == "r") and f.place and not (off and off[f.kind]) and not (side and (f.side or 0) > 0 and f.side ~= side) then
					local name = f.kind .. f.place
					local p = by[name]
					if not p then p = { name = f.place, kind = f.kind, sum = 0 } by[name] = p places[#places + 1] = p end
					if not took[name] then -- only the best for each place on the body
						took[name] = true
						local gain = list.Better(c, now, list.plus)
						p.sum = p.sum + gain
						p[#p + 1] = { c = c, spot = spot, way = f, gain = gain, list = list }
					end
				end
			end
		end
	end
	for _, p in ipairs(places) do table.sort(p, function(a, b) if a.gain ~= b.gain then return a.gain > b.gain end return a.c.item.id < b.c.item.id end) end
	table.sort(places, function(a, b) if a.sum ~= b.sum then return a.sum > b.sum end if a.name ~= b.name then return a.name < b.name end return a.kind < b.kind end)
	return places
end
