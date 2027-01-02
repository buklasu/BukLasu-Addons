-- The page with the best things from everywhere: for each place on the body, or for each place in the world.
local _, ns = ...

local INNER = 700
local page, view, draw, head, info, more
local rows, chips = {}, {}
local open, open2, away = nil, nil, false

local ICON = { ah = "INV_Misc_Coin_01", q = "INV_Misc_Note_01", d = "INV_Misc_Key_10", R = "INV_Misc_Head_Dragon_01", c = "Trade_BlackSmithing", v = "INV_Misc_Bag_10", r = "INV_Shirt_GuildTabard_01", p = "INV_Sword_27", o = "INV_Misc_Map_01" }
local TELL = { ah = "Things you can buy from other players.", q = "Rewards for quests.", d = "Dungeon bosses and what else falls there.", R = "Barrow Deeps, Hyjal Summit and Onyxia's Lair. The raids that are not open yet are left out.",
	c = "Made by your own profession, bound to you. What others can make and sell stands under Auction.", v = "Sold for gold, marks or tokens; the dungeon sets are here too.", r = "Sold to those a faction likes well enough.", p = "Rewards for honor, by rank.", o = "Named enemies out in the world, and things that can drop anywhere." }
local COLOR = { ah = "|cffffd100", q = "|cffffe97a", d = "|cff73b8ff", R = "|cffd08cff", c = "|cffffa95c", v = "|cffe6ddc9", r = "|cff7fe07f", p = "|cffff8f7a", o = "|cffb8e0c8" }

local function Off() ns.db.nogear = ns.db.nogear or {} return ns.db.nogear end

local function Pct(g) return ("%s%+.1f%%|r"):format(g >= 0.05 and "|cff7fe07f" or g <= -0.05 and "|cffff7a5c" or "|cffb8b2a4", g) end
local function GainText(list, c, now, plus, top)
	if c.mine then return top and "|cff7fe07fbest, you have it|r" or "|cff99d9ffyou wear it|r" end
	if next(ns.Who().worn) then return Pct(list.Better(c, now, plus)) end
	-- A class only looked at: against the best of the list.
	if c.value >= list[1].value - 0.05 then return "|cff7fe07fthe best|r" end
	return ("|cffd8c8a0%.1f%%|r"):format(list.Gain(c, list[1].value))
end

local hover
local function Tooltip(f)
	hover = f
	local c, list, s = f.c, f.list, f.set
	if not c then return end
	local char = ns.Who()
	local worn = next(char.worn) ~= nil
	local top = s and s.list[s.at] or list[1]
	local mine, dps = s and s.worn, f.spot and f.spot[5]
	if not s then -- from the list of places: against the weaker one you wear
		mine = list.worn
		if list.twin and (list.now2 or 0) < (list.now or 0) or not mine then mine = list.twin or mine end
	end
	local heads, cols, foot = {}, {}, {}
	local now, plus, second = s and s.now, s and s.plus, s and s.second
	if not s then
		now, plus = list.now, list.plus
		if list.now2 and list.now2 < now then now, plus, second = list.now2, list.plus2, true end
	end
	local partner = not c.mine and list.both and list.partner
	if c.mine then heads[1] = { "You wear it", "" }
	elseif worn then
		heads = ns.Answers(char, list, c, now, plus, second, foot)
	else heads[1] = { list.sim and "Your whole damage, against the best one" or "All your gear, against the best one", c.value >= list[1].value - 0.05 and "|cff7fe07fthe best|r" or list.Gain(c, list[1].value), true } end
	local function column(title, o)
		local item, enchants, price = ns.Together(partner and list or { BestEnch = list.BestEnch }, o)
		return { title = title, item = item, enchants = enchants, price = price }
	end
	cols[1] = column(partner and "These two together" or "This one", c)
	if c.mine then
		cols[1].enchants = {}
		for _, w in pairs(char.worn) do local e = w.id == c.item.id and w.ench and ns.Enchant(w.ench) if e then cols[1].enchants = { e.name } end end
	end
	if top and top.item.id ~= c.item.id and not c.mine then
		cols[2] = column("The best on the list", top)
		if worn then heads[#heads + 1] = { "Against the best on the list", list.Gain(c, top.value), true } end
	end
	if worn and not c.mine then
		local twin = list.twin and list.worn and (mine == list.twin and list.worn or list.twin) or nil
		if twin then cols[#cols + 1] = { title = "You wear, stays", item = twin, worn = true, stays = true } end
		if list.both then mine = ns.Merge(char.worn[16], char.worn[17]) end
		cols[#cols + 1] = { title = twin and "You wear, goes out" or list.both and mine.second and "You hold, both" or "You wear", item = mine, worn = true }
	end
	-- First of all what has to be learned, for every thing in the window that is not worn.
	local at, seen = 1, {}
	for _, col in ipairs(cols) do
		for _, x in ipairs(not col.worn and { col.item or {}, col.item and col.item.second or nil } or {}) do
			local line = ns.LearnLine(char, x)
			if line and not seen[x.id] then seen[x.id] = true table.insert(foot, at, { line, 1, 0.6, 0.3 }) at = at + 1 end
		end
	end
	local side = ns.Side(char)
	foot[#foot + 1] = { "Where from:", 1, 0.82, 0.12 }
	for _, w in ipairs(c.item.from or {}) do
		if not (side and (w.side or 0) > 0 and w.side ~= side) then
			foot[#foot + 1] = { COLOR[w.kind] .. ns.WayText(w) .. "|r" .. ((w.side or 0) > 0 and (w.side == 1 and "  |cff8ab8ffAlliance|r" or "  |cffff7a6bHorde|r") or "") }
		end
	end
	if not c.mine then ns.SetNotes(char, c.item, mine, foot) end
	local area = ns.AREA and ns.AREA[c.item.id]
	if area then foot[#foot + 1] = { area[2], 0.56, 0.84, 0.75 } end
	local p = ns.Proc(c.item.id)
	if p and not p.known and not (list.sim and c.sim) then foot[#foot + 1] = { "Cannot be counted: " .. p.name, 1, 0.6, 0.3 } end
	if list.sim and not c.sim then foot[#foot + 1] = { "Not simulated on its own, told from its stats." } end
	if c.guide then foot[#foot + 1] = { "Also in the best-in-slot lists of the guides.", 1, 0.82, 0.3 } end
	ns.Versus(f, cols, heads, foot)
end

local function MakeRow()
	local f = CreateFrame("Button", nil, view.page)
	f:RegisterForClicks("LeftButtonUp")
	f.back = ns.Fill(f, "BACKGROUND", 0, 0, 0, 0.28)
	f.back:SetPoint("TOPLEFT", 0, -1)
	f.back:SetPoint("BOTTOMRIGHT", 0, 1)
	f.glow = ns.Fill(f, "BACKGROUND", 1, 0.82, 0.12, 0.1, 1)
	f.glow:SetAllPoints(f.back)
	f.glow:Hide()
	f.icon = ns.Icon(f, 34)
	f.second = ns.Icon(f, 32)
	f.slot = ns.Text(f, 11, nil, 0.72, 0.7, 0.64)
	f.name = ns.Text(f, 14)
	f.name:SetWordWrap(false)
	f.from = ns.Text(f, 12)
	f.from:SetWordWrap(false)
	f.star = ns.Text(f, 11, nil, 1, 0.82, 0.3)
	f.gain = ns.Text(f, 14)
	f.gain:SetJustifyH("RIGHT")
	f.arrow = ns.Text(f, 14)
	f.find = ns.Button(f, "Find", 46, function() if f.c then ns.Find({ kind = "gear", id = f.c.item.id, name = f.c.item.name }) end end, 12, 24)
	f.find:SetPoint("RIGHT", -116, 0)
	f.track = ns.Fill(f, "ARTWORK", 0, 0, 0, 0.6)
	f.track:SetSize(90, 6)
	f.track:SetPoint("RIGHT", -30, -11)
	f.bar = ns.Fill(f, "ARTWORK", 0.45, 0.8, 0.35, 0.95, 1)
	f.bar:SetHeight(6)
	f.bar:SetPoint("LEFT", f.track, "LEFT")
	f:SetScript("OnEnter", function(self) self.glow:Show() Tooltip(self) end)
	f:SetScript("OnLeave", function(self) hover = nil self.glow:Hide() ns.HideVersus() end)
	f:SetScript("OnClick", function(self)
		if IsModifiedClick("CHATLINK") and self.c then
			local link = select(2, C_Item.GetItemInfo(self.c.item.id))
			if link then HandleModifiedItemClick(link) end
		elseif self.run then self.run() end
	end)
	return f
end

local used
local function Row(y, h, x)
	used = used + 1
	local f = rows[used] or MakeRow()
	rows[used] = f
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", x or 0, -y)
	f:SetSize(INNER - (x or 0), h)
	f.c, f.list, f.run, f.set, f.spot = nil, nil, nil, nil, nil
	for _, k in ipairs({ "slot", "name", "from", "star", "gain", "arrow" }) do f[k]:SetText("") f[k]:ClearAllPoints() end
	f.icon:Show()
	f.bar:Hide() f.track:Hide() f.second:Hide() f.find:Hide()
	f:Show()
	return f
end

local function Item(f, c, list, small, label, gain)
	local q = ns.QUALITY[c.item.q] or ns.QUALITY[1]
	f.c, f.list = c, list
	f.icon:SetSize(small and 26 or 36, small and 26 or 36)
	f.icon:ClearAllPoints()
	f.icon:SetPoint("LEFT", small and 6 or 88, 0)
	f.icon.tex:SetTexture(c.item.icon)
	f.icon.color(q, 0.9)
	local left = small and 42 or 134
	if label then
		f.slot:SetPoint("LEFT", 8, 0)
		f.slot:SetText(label)
	end
	local item = c.item
	f.name:SetPoint("TOPLEFT", left, small and -4 or -6)
	f.name:SetWidth(INNER - left - 244 - (small and 28 or 0))
	f.name:SetText(item.name .. (item.stats.dps and ("  |cffb8b2a4%.1f dps, %.1f sec|r"):format(item.stats.dps, item.speed) or ""))
	f.name:SetTextColor(q[1], q[2], q[3])
	f.from:SetPoint("TOPLEFT", left, small and -20 or -25)
	f.from:SetWidth(INNER - left - 244 - (small and 28 or 0))
	local way, text, price = c.way, nil, nil
	if way then
		text = COLOR[way.kind] .. ns.WayText(way) .. "|r"
		if way.kind == "ah" then
			local sold
			price, sold = ns.Price(item.id)
			text = text .. (ns.HasPrices() and not sold and "   |cffb8b2a4not for sale now|r" or "")
			price = price and ns.Money(price) or "|cff8c887fno price|r"
		end
	end
	local area = ns.AREA and ns.AREA[item.id]
	if area and not small then text = (text or "") .. "   |cff8fd6c0" .. area[1] .. "|r" end
	local learn, where = ns.ToLearn(ns.Who(), item)
	if learn then text = ("|cffff9a5clearn %s first%s|r   "):format(learn, where and ": " .. where or "") .. (text or "") end
	-- The button stands before the numbers; what would run into it goes to the line with the place.
	local sold = way ~= nil and way.kind == "ah"
	f.find:SetShown(sold)
	if sold and c.guide then text = text .. "   |cffffd14din the guides|r" end
	f.from:SetText(text or "")
	local under = (c.guide and not sold and "in the guides" or "") .. (c.guide and not sold and price and "   " or "") .. (price or "")
	f.gain:SetPoint("RIGHT", -30, under ~= "" and 8 or 0)
	f.gain:SetText(gain)
	if under ~= "" then f.star:SetPoint("RIGHT", -30, -9) f.star:SetText(under) end
end

-- On top: two-hander, two weapons, shield or off hand, which of them wins, and what kind of weapon.
local function Hands(char, level, off, y)
	local ways, build = ns.BestHands(char, level, off), ns.Build(char)
	if #ways == 0 then return y end
	local style = ns.Style(char)
	local mine
	for _, w in ipairs(ways) do
		if w.style == style then mine = w end
		if #ways > 1 then
			local f = Row(y, 46)
			local on = w.style == style
			f.back:SetColorTexture(on and 0.3 or 0, on and 0.24 or 0, on and 0.08 or 0, on and 0.4 or 0.3)
			f.icon:SetSize(32, 32)
			f.icon:ClearAllPoints()
			f.icon:SetPoint("LEFT", 8, 0)
			f.icon.tex:SetTexture(w[1].item.icon)
			f.icon.color(ns.QUALITY[w[1].item.q] or ns.QUALITY[1], 0.9)
			if w[2] then
				f.second:SetPoint("LEFT", 44, 0)
				f.second.tex:SetTexture(w[2].item.icon)
				f.second.color(ns.QUALITY[w[2].item.q] or ns.QUALITY[1], 0.9)
				f.second:Show()
			end
			f.name:SetPoint("TOPLEFT", 86, -6)
			f.name:SetWidth(INNER - 86 - 170)
			f.name:SetTextColor(1, 0.82, 0.12)
			f.name:SetText(w.name .. (on and "   |cff99d9ffshown below|r" or ""))
			f.from:SetPoint("TOPLEFT", 86, -25)
			f.from:SetWidth(INNER - 86 - 170)
			local learn = ns.ToLearn(char, w[1].item) or w[2] and ns.ToLearn(char, w[2].item)
			f.from:SetText(w[1].item.name .. (w[2] and " + " .. w[2].item.name or "") .. (learn and ("   |cffff9a5clearn %s first|r"):format(learn) or ""))
			f.gain:SetPoint("RIGHT", -12, 0)
			f.gain:SetText(w.top and "|cff7fe07fthe best|r" or w.share > -0.05 and "|cff7fe07fas good|r" or ("|cffff7a5c%.1f%%|r"):format(w.share))
			if w.mine then f.gain:ClearAllPoints() f.gain:SetPoint("RIGHT", -12, 7) f.star:SetPoint("RIGHT", -12, -10) f.star:SetText(("against yours %+.1f%%"):format(w.mine)) end
			f.run = function() char.style, char.pick = w.style, {} ns.Changed() ns.DrawGear() end
			y = y + 47
		end
	end
	-- Kinds of weapons and what to look out for.
	local kinds = mine and mine.first and ns.BestKinds(mine.first, mine.all) or {}
	local note = ns.HANDNOTE[char.class .. ":" .. build.id] or ns.HANDNOTE[char.class .. ":*"]
	local from = ns.DualFrom(char)
	if from then note = ("|cffffd100Dwie bronie naraz dopiero od %d poziomu, wtedy uczy tego trener klasy.|r"):format(from) .. (note and " " .. note or "") end
	page.kinds:SetShown(#kinds > 1)
	if #kinds > 1 then
		local out = {}
		for i, k in ipairs(kinds) do
			if i > 5 then break end
			out[i] = ("|cffffd100%s|r %.1f sec %s"):format(k.kind, k.item.speed, i == 1 and "|cff7fe07fbest|r" or k.share > -0.05 and "|cff7fe07fas good|r" or ("|cffff7a5c%.1f%%|r"):format(k.share))
		end
		page.kinds:SetPoint("TOPLEFT", 4, -(y + 6))
		page.kinds:SetText((mine.style == "2h" and "By kind:  " or "Main hand by kind:  ") .. table.concat(out, "   "))
		y = y + 24
	end
	page.note:SetShown(note ~= nil)
	if note then
		page.note:SetPoint("TOPLEFT", 4, -(y + 4))
		page.note:SetText(note)
		y = y + ns.Tall(page.note, 14) + 14
	end
	return y
end

local function BySlot(char, level, off)
	local y = Hands(char, level, off, 0)
	local set = ns.BestSet(char, level, off)
	local sum, sets, arms = 0, {}, {}
	for _, s in ipairs(set) do if s.list[s.at] and not s.list[s.at].mine then arms[#arms + 1] = s.list[s.at].item end end
	ns.Notice(char, "gear", arms)
	for _, s in ipairs(set) do
		local list = s.list
		local c = list[s.at]
		local f = Row(y, 46)
		Item(f, c, list, false, s.name, GainText(list, c, s.now, s.plus, true))
		f.set, f.spot = s, s.spot
		f.back:SetColorTexture(c.mine and 0.1 or 0, c.mine and 0.16 or 0, c.mine and 0.1 or 0, 0.3)
		f.arrow:SetPoint("RIGHT", -10, 0)
		f.arrow:SetText(open == s.key and "|cffffd100-|r" or "|cffffd100+|r")
		f.run = function() open = open ~= s.key and s.key or nil ns.DrawGear() end
		y = y + 47
		if next(char.worn) and not c.mine then
			local g = list.Better(c, s.now, s.plus)
			if not (list.both and s.key == "off") then sum = sum + math.max(0, g) end -- a pair is told once
		end
		local set1 = ns.SetName(c.item.id)
		if set1 and not c.mine then sets[set1] = (sets[set1] or 0) + 1 end
		if open == s.key then
			-- The rest, and among them what you wear.
			local shown = 0
			-- Of two rings or trinkets the other line's best is not told again.
			local other = s.spot.other and (s.at == 1 and 2 or 1)
			for i, o in ipairs(list) do
				if i ~= s.at and i ~= other and (shown < 9 or o.mine) then
					shown = shown + 1
					local g = Row(y, 38, 28)
					Item(g, o, list, true, nil, GainText(list, o, s.now, s.plus))
					g.set, g.spot = s, s.spot
					g.back:SetColorTexture(1, 1, 1, 0.04)
					y = y + 38
				end
			end
			y = y + 8
		end
	end
	-- Every piece was told with the whole bonus; together it comes only once.
	for name, n in pairs(sets) do
		local bonus, need = ns.SetBonus(char, name)
		local all = ns.SIM60[ns.Build(char).id]
		local own = ns.Own(char)
		if bonus and n >= need then sum = sum - bonus * (n - 1) * (own and all.base / own.base or 1) end
	end
	return y, next(char.worn) and sum or nil
end

-- Whose numbers these are: counted by the launcher for this very gear, or the common ones.
function ns.OwnNote(char)
	local own, all = ns.Own(char)
	if not own then return "From the WoWSims fight simulator, with the best enchants." end
	if char.sign and char.sign ~= all.sign then return ("|cffffb347From %s, you have changed your gear since.|r"):format(all.at) end
	return ("|cff7fe07fCounted for your gear, %s.|r"):format(all.at)
end

local function ByPlace(char, level, off)
	local y = 0
	local places = ns.BestPlaces(char, level, off)
	local most = places[1] and places[1].sum or 1
	for i, p in ipairs(places) do
		if i > 30 or p.sum <= 0 then break end
		local f = Row(y, 44)
		f.icon:SetSize(34, 34)
		f.icon:ClearAllPoints()
		f.icon:SetPoint("LEFT", 6, 0)
		f.icon.tex:SetTexture("Interface\\Icons\\" .. ICON[p.kind])
		f.icon.color(ns.Metal(), 0.9)
		f.name:SetPoint("TOPLEFT", 50, -5)
		f.name:SetWidth(430)
		local a = ns.Accent()
		f.name:SetTextColor(a[1], a[2], a[3])
		f.name:SetText(p.name .. "  |cffb8b2a4" .. (p.kind == "d" and "dungeon" or p.kind == "R" and "raid" or p.kind == "q" and "quests" or "reputation") .. "|r")
		f.from:SetPoint("TOPLEFT", 50, -24)
		f.from:SetWidth(430)
		local names = {}
		for n = 1, math.min(3, #p) do names[n] = p[n].spot[2]:lower() .. (" %+.1f%%"):format(p[n].gain) end
		f.from:SetText(table.concat(names, ", ") .. (#p > 3 and (" and %d more"):format(#p - 3) or ""))
		f.gain:SetPoint("RIGHT", -30, 7)
		f.gain:SetText(#p == 1 and "1 upgrade" or #p .. " upgrades")
		f.bar:SetWidth(math.max(4, 90 * p.sum / most))
		f.bar:Show() f.track:Show()
		f.arrow:SetPoint("RIGHT", -10, 0)
		f.arrow:SetText(open2 == p.kind .. p.name and "|cffffd100-|r" or "|cffffd100+|r")
		f.back:SetColorTexture(0, 0, 0, 0.3)
		f.run = function() open2 = open2 ~= p.kind .. p.name and p.kind .. p.name or nil ns.DrawGear() end
		y = y + 45
		if open2 == p.kind .. p.name then
			for _, u in ipairs(p) do
				local g = Row(y, 38, 28)
				Item(g, { item = u.c.item, way = u.way, guide = u.c.guide, sim = u.c.sim, value = u.c.value }, u.list, true, nil, ("|cffb8b2a4%s|r  "):format(u.spot[2]:lower()) .. Pct(u.gain))
				g.spot = u.spot
				g.back:SetColorTexture(1, 1, 1, 0.04)
				y = y + 38
			end
			y = y + 8
		end
	end
	return y, places
end

function ns.DrawGear()
	head()
	local char, off = ns.Who(), Off()
	local level = ns.Level(char)
	for _, b in ipairs(chips) do b.Set(not off[b.kind]) b.icon:SetAlpha(off[b.kind] and 0.35 or 1) end
	page.bySlot.Set(not away)
	page.byPlace.Set(away)
	used = 0
	page.kinds:Hide()
	page.note:Hide()
	local y
	if away then
		y = ByPlace(char, level, off)
		info:SetText(y == 0 and "Nothing better waits in the places ticked above." or "Where the most better things wait for you. Click a place to see them.")
	else
		local sum
		y, sum = BySlot(char, level, off)
		local sim = level >= 60 and ns.SIM60[ns.Build(char).id]
		local own = sim and ns.Own(char)
		if own and not next(off) then
			info:SetText(("|cffffd100Yours: %.0f damage a second. This whole set: %.0f, so %+.0f%%.|r  "):format(own.base, own.full, (own.full / own.base - 1) * 100) .. ns.OwnNote(char))
		else
			local all = sum and sum > 0.05 and ("|cffffd100Everything below together: about %+.0f%% %s.|r  "):format(sum, sim and "damage" or "to your gear") or ""
			info:SetText(all .. (sim and "One whole set, its bonus counted too." or "By what your build needs, with the best enchants."))
		end
	end
	for i = used + 1, #rows do rows[i]:Hide() end
	view.Fit(y)
	if hover and hover:IsVisible() and hover.c then Tooltip(hover) else hover = nil ns.HideVersus() end
end

function ns.GearView(places) away = places ns.Open("gear") end

function ns.MakeGear(parent, inner)
	page, INNER = parent, inner
	head = ns.Header(page)
	page.byPlace = ns.Button(page, "Where to go", 96, function() ns.GearView(true) end)
	page.byPlace:SetPoint("TOPRIGHT", -44, -80)
	ns.Tip(page.byPlace, "Where to go", "Dungeons, raids, quests and reputations by how much better things they have for you than what you wear.")
	page.bySlot = ns.Button(page, "Best", 62, function() ns.GearView(false) end)
	page.bySlot:SetPoint("RIGHT", page.byPlace, "LEFT", -4, 0)
	ns.Tip(page.bySlot, "Best", "The best thing for every place on the body from the sources chosen below. Click a line for the next best ones.")
	local w = (inner - 8 * 4) / 9
	for i, k in ipairs(ns.KINDS) do
		local b = ns.Button(page, k[2], w, function()
			local off = Off()
			off[k[1]] = not off[k[1]] or nil
			ns.DrawGear()
		end, 11, 40)
		b.kind = k[1]
		b:SetPoint("TOPLEFT", 36 + (i - 1) * (w + 4), -112)
		b.icon = b:CreateTexture(nil, "ARTWORK")
		b.icon:SetTexture("Interface\\Icons\\" .. ICON[k[1]])
		b.icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
		b.icon:SetSize(18, 18)
		b.icon:SetPoint("TOP", 0, -4)
		b.text:ClearAllPoints()
		b.text:SetPoint("BOTTOM", 0, 4)
		ns.Tip(b, k[2], TELL[k[1]], "Click to leave it out or take it back.")
		chips[i] = b
	end
	info = ns.Text(page, 12, "", 0.75, 0.73, 0.67)
	info:SetPoint("TOPLEFT", 38, -159)
	view = ns.Scroll(page, inner)
	page.kinds = ns.Text(view.page, 12)
	page.kinds:SetWidth(inner - 8)
	page.kinds:SetWordWrap(false)
	page.note = ns.PolishText(view.page, 14, "", 0.9, 0.87, 0.8)
	page.note:SetWidth(inner - 8)
	page.note:SetWordWrap(true)
	view:SetPoint("TOPLEFT", 36, -178)
	view:SetPoint("BOTTOMRIGHT", -780 + 36 + inner, 30)
end
