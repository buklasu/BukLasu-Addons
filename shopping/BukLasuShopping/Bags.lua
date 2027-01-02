-- What to do with the things in the bags: put on, auction, disenchant, or sell to the vendor. At a vendor it opens by itself.
local _, ns = ...
local Text, Fill = ns.PolishText, ns.Fill

---------------------------------------------------------------
-- Disenchanting, as in Classic: what a green or blue turns into by its item level
---------------------------------------------------------------
-- { up to item level, skill needed, { dust, from, to }, { essence, from, to }, { shard of a green, its chance }, shard of a blue }
local DUST = {
	{ 15, 1, { 10940, 1, 2 }, { 10938, 1, 2 }, nil, 10978 },
	{ 20, 1, { 10940, 2, 3 }, { 10939, 1, 2 }, { 10978, 0.05 }, 10978 },
	{ 25, 25, { 10940, 4, 6 }, { 10998, 1, 2 }, { 10978, 0.10 }, 10978 },
	{ 30, 50, { 11083, 1, 2 }, { 11082, 1, 2 }, { 11084, 0.05 }, 11084 },
	{ 35, 75, { 11083, 2, 5 }, { 11134, 1, 2 }, { 11138, 0.05 }, 11138 },
	{ 40, 100, { 11137, 1, 2 }, { 11135, 1, 2 }, { 11139, 0.05 }, 11139 },
	{ 45, 125, { 11137, 2, 5 }, { 11174, 1, 2 }, { 11177, 0.05 }, 11177 },
	{ 50, 150, { 11176, 1, 2 }, { 11175, 1, 2 }, { 11178, 0.05 }, 11178 },
	{ 55, 175, { 11176, 2, 5 }, { 16202, 1, 2 }, { 14343, 0.05 }, 14343 },
	{ 60, 200, { 16204, 1, 2 }, { 16203, 1, 2 }, { 14344, 0.05 }, 14344 },
	{ 65, 225, { 16204, 2, 5 }, { 16203, 2, 3 }, { 14344, 0.05 }, 14344 },
}
-- What it brings on average, and the skill it takes. nil: no prices, or it cannot be done.
function ns.Disenchant(level, quality, weapon)
	if quality ~= 2 and quality ~= 3 then return end
	for _, d in ipairs(DUST) do
		if level <= d[1] then
			if quality == 3 then return ns.Price(d[6]), d[2] end
			local shard = d[5] and d[5][2] or 0
			local essence = weapon and 0.75 or 0.2
			local sum = 0
			for _, part in ipairs({ { d[3], 1 - shard - essence }, { d[4], essence } }) do
				local price = ns.Price(part[1][1])
				if not price then return nil, d[2] end
				sum = sum + price * part[2] * (part[1][2] + part[1][3]) / 2
			end
			return sum + (shard > 0 and (ns.Price(d[5][1]) or 0) * shard or 0), d[2]
		end
	end
end

-- Another character of yours that can take it apart: same realm and side.
local function Friend(skill)
	local me, best = ns.Me(), nil
	for _, c in pairs(ns.db.chars) do
		if c ~= me and c.name and c.realm == me.realm and c.side == me.side and (c.enchanting or 0) >= skill and (not best or c.enchanting > best.enchanting) then best = c end
	end
	return best
end

---------------------------------------------------------------
-- One thing
---------------------------------------------------------------
local TOOLS = { [5956] = true, [2901] = true, [7005] = true, [6219] = true, [10498] = true, [778] = true, [1819] = true, [1893] = true, [1959] = true, [9465] = true, [12709] = true }
local NOGEAR = { [""] = true, INVTYPE_NON_EQUIP = true, INVTYPE_NON_EQUIP_IGNORE = true, INVTYPE_BAG = true, INVTYPE_QUIVER = true, INVTYPE_BODY = true, INVTYPE_TABARD = true, INVTYPE_AMMO = true }

-- Is it better than what you wear? "now", "later" with the level, "learn" with the kind of weapon; else nil.
local function Better(link, id)
	local ok, c = pcall(ns.Compare, link)
	if not ok or not c or c.same then return end
	local g = c.fair
	if next(ns.Me().worn) then
		local gain, tried = ns.SimGain(ns.Me(), id)
		if tried and gain then g = gain >= 0.15 and 3 or 0 end
	end
	if g and g < 3 then return end
	if c.early then if c.early <= ns.Me().level + 5 then return "later", c.early end return end -- further away it only fills the bag
	if c.learn then return "learn", select(3, ns.ToLearn(ns.Me(), { class = 2, sub = select(7, C_Item.GetItemInfoInstant(link)) })) or c.learn end
	return "now", c.fair, c.again and c.gain and c.gain < 3 and c.old and c.old.name or nil
end

-- For the small arrows: is it better ("now", "later", "learn"), by how many percent, the same number as in the window of the thing,
-- and how much that is in points, to tell which of several is the best.
function ns.Upgrade(link)
	local id = tonumber(link:match("item:(%d+)"))
	local kind = id and Better(link, id)
	if not kind then return end
	local me = ns.Me()
	if not next(me.worn) then return kind end
	local ok, c = pcall(ns.Compare, link)
	if not ok or not c then return kind end
	local gain, tried = ns.SimGain(me, id)
	local total = ns.WornTotal(me)
	if tried and gain then return kind, gain, gain end
	return kind, c.fair, total > 0 and (c.fairMore or 0) / total * 100 or c.fairMore
end

-- The same, remembered as long as you wear the same. nil: not looked at yet; false: no better.
local ups, upSign = {}, nil
function ns.UpSign()
	local me = ns.Me()
	local sign = table.concat({ me.key or me.name or "", me.sign or "", me.level, me.build or "", me.style or "", ns.Own(me) and 1 or 0 }, "|")
	if sign ~= upSign then upSign, ups, ns.surplus = sign, {}, nil end
	return sign
end
function ns.UpgradeOf(link, only)
	ns.UpSign()
	local u = ups[link]
	if u ~= nil or only then return u end
	local ok, kind, p, rank = pcall(ns.Upgrade, link)
	u = ok and kind and { kind, p, rank } or false
	if C_Item.GetItemInfo(link) then ups[link] = u end
	return u
end

-- Of several better things for one place on the body only the best is to be put on (two rings, two trinkets, two weapons):
-- { [link] = { wear = how many of this very thing, name = what is better } } for all that could be worn now.
local PLACE = { INVTYPE_ROBE = "INVTYPE_CHEST", INVTYPE_WEAPONMAINHAND = "INVTYPE_WEAPON", INVTYPE_SHIELD = "INVTYPE_WEAPONOFFHAND", INVTYPE_HOLDABLE = "INVTYPE_WEAPONOFFHAND", INVTYPE_RANGEDRIGHT = "INVTYPE_RANGED", INVTYPE_THROWN = "INVTYPE_RANGED" }
function ns.Surplus()
	ns.UpSign()
	if ns.surplus then return ns.surplus end
	local by, out, whole = {}, {}, true
	for bag = 0, 4 do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local i = C_Container.GetContainerItemInfo(bag, slot)
			if i and i.hyperlink and not ns.Hidden(i.hyperlink) then
				local _, _, _, place, _, class = C_Item.GetItemInfoInstant(i.hyperlink)
				local u = (class == 2 or class == 4) and ns.UpgradeOf(i.hyperlink)
				if (class == 2 or class == 4) and not C_Item.GetItemInfo(i.hyperlink) then whole = false end -- the game is still fetching it
				if u and u[1] == "now" then
					place = PLACE[place] or place
					by[place] = by[place] or {}
					table.insert(by[place], { link = i.hyperlink, p = u[3] or 0, bound = i.isBound and 1 or 0, at = bag * 100 + slot })
				end
			end
		end
	end
	for place, things in pairs(by) do
		-- The same percent: the one that is bound already, the other can still be sold.
		table.sort(things, function(a, b) if a.p ~= b.p then return a.p > b.p end if a.bound ~= b.bound then return a.bound > b.bound end return a.at < b.at end)
		local room = (place == "INVTYPE_FINGER" or place == "INVTYPE_TRINKET" or place == "INVTYPE_WEAPON" and ns.Style(ns.Me()) == "dual") and 2 or 1
		for n, t in ipairs(things) do
			local o = out[t.link] or { wear = 0 }
			out[t.link] = o
			if n <= room then o.wear = o.wear + 1 else o.name = things[1].link:match("%[(.-)%]") or "?" end
		end
	end
	ns.surplus = whole and out or nil
	return out
end

-- The vendor pays at once and for sure. Anything else has to bring clearly more, and a sum that is felt at this level.
local function Beats(more, than, by)
	local level = ns.Me().level
	return more >= than * by and more >= than + math.max(100, level * level)
end

-- Materials: what each kind of them is for, and the professions this character has (by their number in the game).
local FOR = { [1] = { 202 }, [5] = { 197, 129 }, [6] = { 165 }, [7] = { 164, 202, 186 }, [8] = { 185 }, [9] = { 171 }, [10] = { 164, 165, 171, 197, 202, 333 }, [12] = { 333 } }
local NAMES = { [202] = "inżynierii", [197] = "krawiectwa", [129] = "pierwszej pomocy", [165] = "skórnictwa", [164] = "kowalstwa", [186] = "górnictwa", [185] = "gotowania", [171] = "alchemii", [333] = "zaklinania" }
local function Craft(id, sub)
	for _, skill in ipairs(FOR[sub] or {}) do
		local ok, i = pcall(C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID or error, skill)
		if ok and type(i) == "table" and i.maxRank and not ns.Hidden(i.maxRank) and i.maxRank > 0 then return NAMES[skill] end
	end
	local ok, plan = pcall(ns.GetPlan, ns.Me())
	for _, row in ipairs(ok and plan.rows or {}) do if row.id == id then return "listy zakupów" end end
end

-- { key, value, why } of a thing: key is wear, ah, price, split, send, sell, junk or craft. total: how many of it are in all the bags.
function ns.Advice(link, bound, count, total, over)
	local id = tonumber(link:match("item:(%d+)"))
	local name, _, quality, level, _, _, _, _, place, _, sell, class, sub, bind = C_Item.GetItemInfo(link)
	if not name or not id or not quality then return end
	sell = sell or 0
	if quality == 0 then return sell > 0 and { key = "junk", value = sell * (count or 1) } or nil end
	if class == 7 then
		if quality > 3 then return end
		count = count or 1
		total = math.max(total or count, count)
		local price = not bound and bind ~= 1 and ns.Price(id) or nil
		local craft = Craft(id, sub)
		local out = { key = "sell", value = sell * count, sell = sell * count, ah = price and price * count }
		if craft then out.key, out.why = "craft", "Do " .. craft
		elseif price and Beats(price * 0.95 * total, sell * total, 1.3) then out.key, out.value = "ah", price * 0.95 * count
		elseif sell == 0 or bound or not price and not ns.HasPrices() then return end -- without prices from TSM no advice
		return out
	end
	if quality > 4 or class ~= 2 and class ~= 4 or NOGEAR[place or ""] or TOOLS[id] or class == 2 and (sub == 20 or sub == 14) then return end
	local better, more, enchant = Better(link, id)
	-- over: the name of a better thing in the bags for the same place; then this one is only worth what it sells for.
	if better == "now" and over == nil then
		local s = ns.Surplus()[link]
		over = s and s.wear == 0 and s.name or nil
	end
	if better and not (better == "now" and over) then
		local price = not bound and bind ~= 1 and ns.Price(id)
		return { key = "wear", value = 0, now = better == "now", enchant = enchant, percent = (ns.UpgradeOf(link) or {})[2], why = (better == "later" and ("Na później: od %d poziomu"):format(more) or better == "learn" and ("Lepsza, ale najpierw naucz się: %s"):format(more)
			or type(more) == "number" and more < 500 and ("Lepsze od twojego o %.0f%%"):format(more) or "Lepsze od tego, co masz") .. (enchant and ", z tym samym enchantem (" .. enchant .. ")" or "") .. (price and "   AH " .. ns.Money(price) or "") }
	end
	if quality == 4 then return end
	local free = not bound and bind ~= 1
	local price = free and ns.Price(id) or nil
	local house = price and price * 0.95 or 0
	local split, skill = ns.Disenchant(level or 1, quality, class == 2)
	local me = ns.Me()
	local can = skill and (me.enchanting or 0) >= skill
	local friend = not can and free and split and Friend(skill) or nil
	local out = { key = "sell", value = sell, sell = sell, ah = price, split = split, can = can, friend = friend }
	local function beats(v, by) return Beats(v, out.value, by) end
	if split and can and (beats(split, 1.2) or sell == 0) then out.key, out.value = "split", split end
	if friend and beats(split - 30, 1.5) then out.key, out.value = "send", split - 30 end -- 30 copper for the mail
	if beats(house, 1.5) then out.key, out.value = "ah", house end
	if out.key == "sell" then
		if free and quality >= 2 and not price then out.key = "price"
		elseif sell == 0 then
			if not can then return end
			out.key = "split"
		end
	end
	local w = {}
	if price then w[#w + 1] = "AH " .. ns.Money(price) elseif free then w[#w + 1] = "AH ?" else w[#w + 1] = "przypisane do ciebie" end
	if split then w[#w + 1] = "disenchant " .. ns.Money(split) end
	w[#w + 1] = "handlarz " .. ns.Money(sell)
	out.over = better and over or nil
	out.why = (out.over and "Masz w torbie lepsze na to miejsce: " .. over .. ".  " or "") .. (out.key == "send" and "Wyślij na " .. friend.name .. ".  " or "") .. table.concat(w, "   ")
	return out
end

-- Everything in the bags with its advice, in groups.
local GROUPS = {
	{ "wear", "Załóż, nie sprzedawaj", 0.5, 0.88, 0.5 }, { "junk", "Śmieci", 0.7, 0.68, 0.64 }, { "sell", "Sprzedaj u handlarza", 1, 0.82, 0.12 }, { "split", "Rozbij (disenchant)", 0.78, 0.55, 1 },
	{ "send", "Wyślij do rozbicia na swoją postać", 0.78, 0.55, 1 }, { "ah", "Wystaw na AH", 0.45, 0.85, 1 }, { "price", "Sprawdź cenę na AH", 0.45, 0.85, 1 }, { "keep", "Zostawiasz", 0.6, 0.58, 0.54 },
}
function ns.ScanBags()
	local out, me = {}, ns.Me()
	me.keep = me.keep or {}
	local total, used, surplus = {}, {}, ns.Surplus()
	for bag = 0, 4 do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local i = C_Container.GetContainerItemInfo(bag, slot)
			if i and i.itemID then total[i.itemID] = (total[i.itemID] or 0) + (i.stackCount or 1) end
		end
	end
	for bag = 0, 4 do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local i = C_Container.GetContainerItemInfo(bag, slot)
			if i and i.hyperlink and not ns.Hidden(i.hyperlink) then
				local s, n = surplus[i.hyperlink], (used[i.hyperlink] or 0) + 1
				used[i.hyperlink] = n
				local a = ns.Advice(i.hyperlink, i.isBound, i.stackCount, total[i.itemID], s and (n > s.wear and s.name or false) or nil)
				if a and a.key ~= "craft" then
					if me.keep[i.itemID] then a.key = "keep" end
					a.bag, a.slot, a.link, a.id, a.icon, a.count, a.quality = bag, slot, i.hyperlink, i.itemID, i.iconFileID, i.stackCount or 1, i.quality
					out[a.key] = out[a.key] or {}
					table.insert(out[a.key], a)
				end
			end
		end
	end
	for _, list in pairs(out) do table.sort(list, function(a, b) if a.value ~= b.value then return a.value > b.value end if a.bag ~= b.bag then return a.bag < b.bag end return a.slot < b.slot end) end
	return out
end

---------------------------------------------------------------
-- The window
---------------------------------------------------------------
local W, ROW = 430, 24
local skipped = {} -- passed over with the big button, until the window closes
local win, list, rows, heads, Draw = nil, nil, {}, {}, nil
local function AtVendor() return ns.atVendor and (not MerchantFrame or MerchantFrame:IsShown()) end

-- Sells these, a few at a time, each only if it still lies where it was seen. Twelve at most: so many can be bought back.
local selling
local function Sell(things)
	if not AtVendor() or selling then return end
	selling = true
	local n = 0
	local function step()
		n = n + 1
		local a = things[n]
		if not a or n > 12 or not AtVendor() or InCombatLockdown() then selling = nil if win and win:IsShown() and not InCombatLockdown() then Draw() end return end
		local i = C_Container.GetContainerItemInfo(a.bag, a.slot)
		if i and i.hyperlink == a.link and not i.isLocked then C_Container.UseContainerItem(a.bag, a.slot) end
		C_Timer.After(0.12, step)
	end
	step()
end

local function Keep(a)
	local k = ns.Me().keep
	k[a.id] = not k[a.id] or nil
	GameTooltip:Hide()
	Draw()
end

-- What a click does: as advised; Shift sells anyway, Alt disenchants, the right button keeps.
local function Click(a, button)
	if not a or InCombatLockdown() then return end
	if button == "RightButton" then if a.key ~= "wear" then Keep(a) end return end
	if a.key == "keep" or IsAltKeyDown and IsAltKeyDown() then return end
	if IsShiftKeyDown() then Sell({ a }) return end
	if a.key == "wear" then if a.now then C_Item.EquipItemByName(a.link) end
	elseif a.key == "sell" or a.key == "junk" then Sell({ a })
	elseif a.key == "ah" or a.key == "price" then ns.Say("Lepiej na AH. Shift+klik sprzeda u handlarza mimo to.") end
end

local function Row(n)
	if rows[n] then return rows[n] end
	-- Only the game's own kind of button may cast, so every line is one: with Disenchant on it where that is the advice.
	local f = CreateFrame("Button", "BukLasuPathBag" .. n, list.page, "SecureActionButtonTemplate")
	f:SetSize(W - 60, ROW - 2)
	f:RegisterForClicks("AnyUp", "AnyDown")
	Fill(f, "BACKGROUND", 0, 0, 0, 0.3):SetAllPoints()
	local glow = f:CreateTexture(nil, "HIGHLIGHT")
	glow:SetAllPoints()
	glow:SetColorTexture(1, 0.85, 0.4, 0.1)
	f.bar = Fill(f, "ARTWORK", 1, 1, 1, 1)
	f.bar:SetPoint("TOPLEFT") f.bar:SetPoint("BOTTOMLEFT") f.bar:SetWidth(3)
	f.tex = f:CreateTexture(nil, "ARTWORK")
	f.tex:SetSize(18, 18)
	f.tex:SetPoint("LEFT", 7, 0)
	f.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	f.name = Text(f, 13)
	f.name:SetPoint("LEFT", 31, 0)
	f.name:SetWidth(206)
	f.name:SetJustifyH("LEFT")
	if f.name.SetWordWrap then f.name:SetWordWrap(false) end
	f.act = Text(f, 13)
	f.act:SetPoint("RIGHT", -7, 0)
	f.worth = ns.Text(f, 12)
	f.worth:SetPoint("RIGHT", -70, 0)
	f:SetScript("PostClick", function(self, button, down) if not down then Click(self.it, button) end end)
	f:SetScript("OnEnter", function(self)
		local a = self.it
		GameTooltip:SetOwner(self, "ANCHOR_LEFT")
		if GameTooltip.SetBagItem then GameTooltip:SetBagItem(a.bag, a.slot) end
		GameTooltip:AddLine(" ")
		if a.why then GameTooltip:AddLine(a.why, 0.85, 0.83, 0.77, true) end
		if a.key == "wear" then if a.now then GameTooltip:AddLine("Click: put it on", 0.5, 0.88, 0.5) end
		elseif a.key == "keep" then GameTooltip:AddLine("Right click: stop keeping it", 1, 0.82, 0.2)
		else
			if a.key == "split" and a.can then GameTooltip:AddLine("Click: disenchant", 0.8, 0.6, 1)
			elseif a.key == "sell" or a.key == "junk" then GameTooltip:AddLine(AtVendor() and "Click: sell" or "Talk to a vendor to sell it", 0.5, 0.88, 0.5)
			else GameTooltip:AddLine("Worth more at the auction house", 0.45, 0.85, 1) end
			if a.key ~= "sell" and a.key ~= "junk" and AtVendor() then GameTooltip:AddLine("Shift-click: sell to the vendor anyway", 1, 0.82, 0.2) end
			if a.can and a.key ~= "split" then GameTooltip:AddLine("Alt-click: disenchant", 0.8, 0.6, 1) end
			GameTooltip:AddLine("Right click: keep it (never sell)", 0.72, 0.7, 0.64)
		end
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	rows[n] = f
	return f
end

local function Head(n)
	if not heads[n] then
		local t = Text(list.page, 14)
		local s = Text(list.page, 12, "", 0.72, 0.7, 0.64)
		heads[n] = { t, s }
	end
	return heads[n]
end

function Draw()
	if not win or InCombatLockdown() then return end
	local found, vendor, y, n, h = ns.ScanBags(), AtVendor(), 0, 0, 0
	local house = 0
	for _, a in ipairs(found.ah or {}) do house = house + a.value end
	for _, g in ipairs(GROUPS) do
		local things = found[g[1]]
		if things then
			h = h + 1
			local head = Head(h)
			head[1]:SetText(g[2])
			head[1]:SetTextColor(g[3], g[4], g[5])
			head[1]:SetPoint("TOPLEFT", 4, -y - 2)
			local worth = 0
			for _, a in ipairs(things) do worth = worth + a.value end
			head[2]:SetText(g[1] ~= "wear" and g[1] ~= "keep" and g[1] ~= "price" and worth > 0 and ("%d szt.  %s"):format(#things, ns.Money(worth)) or ("%d szt."):format(#things))
			head[2]:ClearAllPoints()
			head[2]:SetPoint("LEFT", head[1], "RIGHT", 10, 0)
			head[1]:Show() head[2]:Show()
			y = y + 21
			for _, a in ipairs(things) do
				n = n + 1
				local f = Row(n)
				f.it = a
				f:SetPoint("TOPLEFT", 0, -y)
				f.bar:SetColorTexture(g[3], g[4], g[5], 0.9)
				f.tex:SetTexture(a.icon)
				local c = ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[a.quality or 1]
				f.name:SetText((a.link:match("%[(.-)%]") or "?") .. (a.count > 1 and " x" .. a.count or ""))
				f.name:SetTextColor(c and c.r or 1, c and c.g or 1, c and c.b or 1)
				f.worth:SetText(a.key == "wear" and a.percent and ("|cff7fe07f+%.0f%%|r"):format(math.min(999, math.max(1, a.percent))) or (a.key == "wear" or a.key == "keep" or a.key == "price") and "" or ns.Money(a.value))
				f.act:SetText(({ wear = a.now and "Załóż" or "Zostaw", ah = "AH", price = "AH ?", split = a.can and "Rozbij" or "Zostaw", send = "Wyślij", sell = "Sprzedaj", junk = "Sprzedaj", keep = "Zostaje" })[a.key])
				f.act:SetTextColor(g[3], g[4], g[5])
				local cast = a.can and ("/cast %s\n/use %d %d"):format(C_Spell.GetSpellName(13262) or "Disenchant", a.bag, a.slot) or nil
				f:SetAttribute("type1", a.key == "split" and cast and "macro" or nil)
				f:SetAttribute("macrotext1", a.key == "split" and cast or nil)
				f:SetAttribute("alt-type1", cast and a.key ~= "keep" and "macro" or nil)
				f:SetAttribute("alt-macrotext1", cast and a.key ~= "keep" and cast or nil)
				f:Show()
				y = y + ROW
			end
			y = y + 5
		end
	end
	for i = n + 1, #rows do rows[i]:Hide() end
	for i = h + 1, #heads do heads[i][1]:Hide() heads[i][2]:Hide() end
	win.none:SetShown(n == 0)
	local tall = math.max(40, math.min(UIParent:GetHeight() * 0.62, y))
	win:SetHeight(tall + 122)
	list:SetHeight(tall)
	list.Fit(y)
	win.sum:SetText((house > 0 and "Na AH weźmiesz około " .. ns.Money(house) .. ".  " or "") .. (ns.HasPrices() and "" or "|cffff9a5cBrak cen z TSM. Zielone i lepsze sprawdź najpierw na AH.|r"))
	-- The big button goes step by step: the junk, then the weak things and materials one after another, then what is to be disenchanted.
	local junk, now = found.junk or {}, nil
	for _, key in ipairs({ "sell", "split" }) do
		for _, a in ipairs(found[key] or {}) do
			if not now and not skipped[a.id] and (key == "sell" and vendor or key == "split" and a.can) then now = a end
		end
	end
	local all = vendor and #junk > 0
	win.step = all and junk or now and { now } or nil
	win.sell:SetShown(win.step ~= nil)
	win.skip:SetShown(win.step ~= nil and not all)
	win.sell:SetWidth(all and W - 48 or W - 138)
	local cut = not all and now and now.key == "split"
	win.cut:SetShown(cut or false)
	win.cut:SetAttribute("macrotext1", cut and ("/cast %s\n/use %d %d"):format(C_Spell.GetSpellName(13262) or "Disenchant", now.bag, now.slot) or nil)
	if all then
		local many, worth = math.min(12, #junk), 0
		for i = 1, many do worth = worth + junk[i].value end
		win.sell.text:SetText(("Sprzedaj śmieci (%d): %s"):format(many, ns.Money(worth)))
	elseif now then
		local name = (now.link:match("%[(.-)%]") or "to") .. (now.count > 1 and " x" .. now.count or "")
		win.sell.text:SetText(cut and ("Rozbij: %s"):format(name) or ("Sprzedaj: %s  %s"):format(name, ns.Money(now.value)))
	end
	win.hint:SetShown(win.step == nil and not vendor and (#junk > 0 or found.sell ~= nil))
end

local function Make()
	win = CreateFrame("Frame", "BukLasuPathBags", UIParent)
	win:SetSize(W, 400)
	win:SetFrameStrata("HIGH")
	win:SetToplevel(true)
	win:SetClampedToScreen(true)
	win:EnableMouse(true)
	win:SetMovable(true)
	win:RegisterForDrag("LeftButton")
	win:SetScript("OnDragStart", win.StartMoving)
	win:SetScript("OnDragStop", function(self) self:StopMovingOrSizing() local p, _, q, x, y = self:GetPoint() ns.db.bagsAt = { p, q, x, y } end)
	local at = ns.db.bagsAt
	if at then win:SetPoint(at[1], UIParent, at[2], at[3], at[4]) else win:SetPoint("CENTER", 120, 60) end
	ns.Dress(win, 0.5, nil, ns.Look())
	local logo = win:CreateTexture(nil, "ARTWORK")
	logo:SetTexture(ns.LOGO)
	logo:SetSize(28, 28)
	logo:SetPoint("TOPLEFT", 22, -18)
	local t = Text(win, 16, "Torby: co z tym zrobić", 1, 0.82, 0.12)
	t:SetPoint("TOPLEFT", 58, -16)
	win.sum = Text(win, 12, "", 0.85, 0.83, 0.77)
	win.sum:SetPoint("TOPLEFT", 58, -35)
	local x = CreateFrame("Button", nil, win, "UIPanelCloseButton")
	x:SetPoint("TOPRIGHT", -10, -10)
	x:SetScript("OnClick", function() if not InCombatLockdown() then win:Hide() end end)
	list = ns.Scroll(win, W - 60)
	list:SetPoint("TOPLEFT", 24, -56)
	list:SetWidth(W - 60)
	win.none = Text(win, 14, "Nic do sprzedania. Torby czyste.")
	win.none:SetPoint("TOP", 0, -64)
	win.sell = ns.Button(win, "", W - 48, function() if win.step then Sell(win.step) end end, 13, 28)
	ns.Polish(win.sell.text, 14)
	win.sell:SetPoint("BOTTOMLEFT", 24, 20)
	ns.Tip(win.sell, "One button, step by step", "First the grey junk, up to 12 at once: so many can be bought back. Then the weak things and materials one by one, then what is to be disenchanted.")
	-- Over it where the step is a spell: only the game's own kind of button may cast.
	win.cut = CreateFrame("Button", "BukLasuPathCut", win, "SecureActionButtonTemplate")
	win.cut:SetAllPoints(win.sell)
	win.cut:SetFrameLevel(win.sell:GetFrameLevel() + 5)
	win.cut:RegisterForClicks("AnyUp", "AnyDown")
	win.cut:SetAttribute("type1", "macro")
	win.cut:Hide()
	win.skip = ns.Button(win, "Pomiń", 84, function()
		local a = win.step and win.step[1]
		if a then skipped[a.id] = true Draw() end
	end, 13, 28)
	ns.Polish(win.skip.text, 14)
	win.skip:SetPoint("BOTTOMRIGHT", -24, 20)
	ns.Tip(win.skip, "Skip", "Leaves it for now and goes on. To keep a thing for good, right-click it in the list.")
	win.hint = Text(win, 13, "Podejdź do handlarza, a sprzedasz to jednym przyciskiem.", 0.72, 0.7, 0.64)
	win.hint:SetPoint("BOTTOM", 0, 27)
	win:SetScript("OnHide", function() skipped = {} end)
	win:Hide()
	tinsert(UISpecialFrames, "BukLasuPathBags")
end

function ns.OpenBags(on)
	if InCombatLockdown() then return end
	if not win then Make() end
	if on == nil then on = not win:IsShown() end
	win:SetShown(on)
	if on then Draw() end
end

local function Worth()
	local found = ns.ScanBags()
	for _, k in ipairs({ "wear", "ah", "price", "split", "send", "sell", "junk" }) do if found[k] then return true end end
end

-- A small button on the bags.
local BAGS = { "EUI_MainBagFrame", "ContainerFrameCombinedBags", "ContainerFrame1" }
local tab
local function Tab()
	local on
	for _, n in ipairs(BAGS) do local f = _G[n] if not on and f and f.IsVisible and f:IsVisible() then on = f end end
	if not on or not ns.db.bags then if tab then tab:Hide() end return end
	if not tab then
		tab = ns.Button(UIParent, "Co sprzedać", 104, function() ns.OpenBags() end, 12, 24)
		ns.Polish(tab.text, 14)
		tab:SetFrameStrata("HIGH")
	end
	tab:ClearAllPoints()
	tab:SetPoint("BOTTOMRIGHT", on, "TOPRIGHT", 0, 3)
	tab:Show()
end

local open, back
local wait
local function Soon() -- many bag events at once, one look
	if wait or not win or not win:IsShown() then return end
	wait = true
	C_Timer.After(0.25, function() wait = nil if win:IsShown() and not selling then Draw() end end)
end
ns.BagEvents = {
	MERCHANT_SHOW = function()
		ns.atVendor = true
		C_Timer.After(0.1, function()
			if not ns.atVendor or InCombatLockdown() then return end
			if win and win:IsShown() then Draw() elseif ns.db.bags and Worth() then open = true ns.OpenBags(true) end
		end)
	end,
	MERCHANT_CLOSED = function()
		ns.atVendor = false
		if win and win:IsShown() and not InCombatLockdown() then if open then win:Hide() else Draw() end end
		open = nil
	end,
	BAG_UPDATE_DELAYED = Soon,
	-- In a fight its buttons may not be touched, so it goes away just before.
	PLAYER_REGEN_DISABLED = function() if win and win:IsShown() then back = true win:Hide() end end,
	PLAYER_REGEN_ENABLED = function() if back then back = nil if ns.atVendor or not open then ns.OpenBags(true) end end end,
}
local e = CreateFrame("Frame")
for name in pairs(ns.BagEvents) do e:RegisterEvent(name) end
e:SetScript("OnEvent", function(_, name) if ns.db and ns.Me() then if name == "BAG_UPDATE_DELAYED" then ns.surplus = nil end ns.BagEvents[name]() end end)
local passed = 0
e:SetScript("OnUpdate", function(_, t) passed = passed + t if passed > 0.4 then passed = 0 if ns.db then Tab() end end end)
