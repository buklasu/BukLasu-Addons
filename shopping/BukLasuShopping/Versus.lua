-- Side by side: the thing under the mouse, the one chosen on the list and the one you wear, stat by stat, with how much better it is.
local _, ns = ...

local COL, LEFT, ROW = 176, 118, 17
local box
local texts, fills, used, filled = {}, {}, 0, 0

local STATS = { { "dps", "Damage a second", 1 }, { "speed", "Speed", 2 }, { "ar", "Armor" }, { "str", "Strength" }, { "agi", "Agility" }, { "sta", "Stamina" }, { "int", "Intellect" }, { "spi", "Spirit" },
	{ "ap", "Attack power" }, { "rap", "Ranged power" }, { "fap", "Feral power" }, { "sp", "Spell power" }, { "heal", "Healing" }, { "sp_arcane", "Arcane damage" }, { "sp_fire", "Fire damage" }, { "sp_frost", "Frost damage" },
	{ "sp_nature", "Nature damage" }, { "sp_shadow", "Shadow damage" }, { "sp_holy", "Holy damage" }, { "crit", "Crit %", 2 }, { "hit", "Hit %", 2 }, { "scrit", "Spell crit %", 2 }, { "shit", "Spell hit %", 2 }, { "haste", "Haste" }, { "exp", "Expertise" }, { "pen", "Armor pierced" },
	{ "mp5", "Mana per 5 sec" }, { "hp5", "Health per 5 sec" }, { "def", "Defense" }, { "dodge", "Dodge %", 2 }, { "parry", "Parry %", 2 }, { "block", "Block %", 2 }, { "bv", "Block value" }, { "barmor", "Bonus armor" }, { "hp", "Health" }, { "mana", "Mana" },
	{ "r_fire", "Fire resistance" }, { "r_frost", "Frost resistance" }, { "r_nature", "Nature resistance" }, { "r_shadow", "Shadow resistance" }, { "r_arcane", "Arcane resistance" } }

local function Text(size, x, y, w, text, r, g, b, right, lines)
	used = used + 1
	local f = texts[used]
	if not f then f = ns.Text(box, 12) texts[used] = f end
	f:SetFont(ns.Face, size, "")
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", x, -y)
	f:SetWidth(w)
	f:SetHeight(0)
	f:SetJustifyV("TOP")
	f:SetWordWrap(lines and true or false)
	f:SetJustifyH(right or "LEFT")
	f:SetTextColor(r or 0.93, g or 0.91, b or 0.86)
	f:SetText(text)
	f:Show()
	return f
end
local function Bar(x, y, w, h, r, g, b, a)
	filled = filled + 1
	local f = fills[filled]
	if not f then f = ns.Fill(box, "BORDER", 0, 0, 0, 1) fills[filled] = f end
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", x, -y)
	f:SetSize(w, h)
	f:SetColorTexture(r, g, b, a)
	f:Show()
end

local function Num(v, places) return ((("%." .. (places or 0) .. "f"):format(v)):gsub("(%..-)0+$", "%1"):gsub("%.$", "")) end
local function Color(v) return v > 0 and "|cff7fe07f" or "|cffff7a5c" end
function ns.Percent(v, small)
	if v > 500 then return "|cff7fe07ffar better|r" end
	if math.abs(v) < (small and 0.05 or 0.5) then return "|cffb8b2a4the same|r" end
	return Color(v) .. ((small and "%+.1f%%|r" or "%+.0f%%|r"):format(v))
end

-- What the game's own window says about its effects: "Equip:", "Use:", "Chance on hit:".
local START = { ITEM_SPELL_TRIGGER_ONEQUIP or "Equip:", ITEM_SPELL_TRIGGER_ONUSE or "Use:", ITEM_SPELL_TRIGGER_ONPROC or "Chance on hit:" }
local function Effects(item)
	local out = {}
	pcall(function()
		local data = C_TooltipInfo and (item.link and C_TooltipInfo.GetHyperlink and C_TooltipInfo.GetHyperlink(item.link) or C_TooltipInfo.GetItemByID and C_TooltipInfo.GetItemByID(item.id))
		for _, l in ipairs(data and data.lines or {}) do
			local t = l.leftText
			if type(t) == "string" and not ns.Hidden(t) then for _, s in ipairs(START) do if t:sub(1, #s) == s and #out < 3 then out[#out + 1] = t end end end
		end
	end)
	if #out == 0 then
		local p = ns.Proc(item.id)
		if p then out[1] = p.name end
	end
	return out
end

local function Quality(item)
	if item.q then return item.q end
	local ok, q = pcall(function() return C_Item.GetItemQualityByID and C_Item.GetItemQualityByID(item.link or item.id) end)
	return ok and type(q) == "number" and not ns.Hidden(q) and q or 1
end

local function Place(from)
	local main = BukLasuShoppingFrame
	local scale = main and main:GetScale() or 1
	box:SetScale(scale)
	box:ClearAllPoints()
	local w, wide = box:GetWidth(), UIParent:GetWidth() / scale
	local left, right = main and main:GetLeft(), main and main:GetRight()
	local top, y = main and main:GetTop(), from:GetTop()
	if left and right and top and y then
		-- Beside the window, at the height of the line; with no room there, under the line or over it.
		local low = box:GetHeight() + 8
		if wide - right >= w + 4 then box:SetPoint("TOPLEFT", UIParent, "BOTTOMLEFT", right + 2, math.max(math.min(y, top), low)) return end
		if left >= w + 4 then box:SetPoint("TOPRIGHT", UIParent, "BOTTOMLEFT", left - 2, math.max(math.min(y, top), low)) return end
		if (from:GetBottom() or 0) >= low then box:SetPoint("TOPRIGHT", from, "BOTTOMRIGHT", -40, -2) return end
	end
	box:SetPoint("BOTTOMRIGHT", from, "TOPRIGHT", -40, 2)
end

local setof
local function SetOf(id)
	if not setof then
		setof = {}
		for _, s in ipairs(ns.SETS) do for v in s[2]:gmatch("%d+") do setof[tonumber(v)] = s[1] end end
	end
	return setof[id]
end
ns.SetName = SetOf
-- What a change does to the sets you wear; their bonuses are not in the percents.
function ns.SetNotes(char, new, gone, foot)
	local a, b = SetOf(new.id), gone and SetOf(gone.id)
	if a == b then return end
	local function count(name) local n = 0 for _, w in pairs(char.worn) do if SetOf(w.id) == name then n = n + 1 end end return n end
	if b then
		local n = count(b)
		if n >= 2 then foot[#foot + 1] = { ("You wear %d of %s, this change leaves %d. A lost set bonus is not in the percent."):format(n, b, n - 1), 1, 0.6, 0.3 } end
	end
	if a and next(char.worn) then
		local n = count(a)
		foot[#foot + 1] = { n > 0 and ("Piece %d of %s for you. A new set bonus is not in the percent."):format(n + 1, a) or "Part of a set: " .. a, 0.55, 0.85, 0.55 }
	end
end

-- cols: { title, item, note } with the thing under the mouse first and the worn one last (worn = true).
-- heads: { text, percent, small } the big numbers on top. foot: { text, r, g, b } lines below.
function ns.Versus(from, cols, heads, foot)
	GameTooltip:Hide()
	if not box then
		box = CreateFrame("Frame", "BukLasuPathVersus", UIParent)
		box:SetFrameStrata("TOOLTIP")
		box:EnableMouse(false)
		box:SetClampedToScreen(true)
		box.art = ns.Dress(box, 0.24, nil, ns.Look())
	end
	box.art.Look(ns.Look())
	used, filled = 0, 0
	local W = LEFT + #cols * COL + 34
	local y = 22
	for i, h in ipairs(heads) do
		Text(i == 1 and 15 or 12, 20, y, W - 170, h[1], i == 1 and 1 or 0.85, i == 1 and 0.82 or 0.83, i == 1 and 0.12 or 0.77)
		Text(i == 1 and 20 or 14, W - 160, y - (i == 1 and 3 or 1), 140, type(h[2]) == "number" and ns.Percent(h[2], h[3]) or h[2], nil, nil, nil, "RIGHT")
		y = y + (i == 1 and 26 or 18)
	end
	y = y + 4
	local m = ns.Metal()
	Bar(18, y, W - 36, 1, m[1], m[2], m[3], 0.8)
	y = y + 6
	local mine = cols[#cols].worn and cols[#cols]
	-- names
	local pairs2 = false
	for _, c in ipairs(cols) do if c.item and c.item.second then pairs2 = true end end
	for i, c in ipairs(cols) do
		local x = LEFT + 18 + (i - 1) * COL
		if c.worn then Bar(x - 6, y - 5, COL, 4000, 0.3, 0.5, 0.75, 0.1) c.shade = fills[filled] end
		Text(11, x, y, COL - 10, c.title, c.worn and 0.6 or 0.72, c.worn and 0.85 or 0.7, c.worn and 1 or 0.64)
		if c.item then
			local q = ns.QUALITY[Quality(c.item)] or ns.QUALITY[1]
			box.icons = box.icons or {}
			local icon = box.icons[i] or ns.Icon(box, 30)
			box.icons[i] = icon
			icon:ClearAllPoints()
			icon:SetPoint("TOPLEFT", x, -(y + 17))
			icon.tex:SetTexture(c.item.icon)
			icon.color(q, 0.9)
			icon:Show()
			local f = Text(12, x + 36, y + 17, COL - 46, c.item.name or "?", q[1], q[2], q[3], nil, true)
			f:SetHeight(30)
			f:SetJustifyV("MIDDLE")
			-- The other hand, when both are told together.
			local two = c.item.second
			box.others = box.others or {}
			if two then
				local p = ns.QUALITY[Quality(two)] or ns.QUALITY[1]
				local icon2 = box.others[i] or ns.Icon(box, 30)
				box.others[i] = icon2
				icon2:ClearAllPoints()
				icon2:SetPoint("TOPLEFT", x, -(y + 51))
				icon2.tex:SetTexture(two.icon)
				icon2.color(p, 0.9)
				icon2:Show()
				local g = Text(12, x + 36, y + 51, COL - 46, two.name or "?", p[1], p[2], p[3], nil, true)
				g:SetHeight(30)
				g:SetJustifyV("MIDDLE")
			elseif box.others[i] then box.others[i]:Hide() end
		else
			if box.others and box.others[i] then box.others[i]:Hide() end
			if box.icons and box.icons[i] then box.icons[i]:Hide() end
			Text(12, x, y + 24, COL - 10, "nothing", 0.6, 0.58, 0.53)
		end
	end
	for i = #cols + 1, #(box.icons or {}) do box.icons[i]:Hide() end
	for i, o in pairs(box.others or {}) do if i > #cols then o:Hide() end end
	y = y + (pairs2 and 88 or 54)
	-- stats
	local n = 0
	for _, s in ipairs(STATS) do
		local any
		local function get(c) return c.item and (s[1] == "speed" and (c.item.speed or 0) or s[1] ~= "speed" and c.item.stats and c.item.stats[s[1]] or 0) or 0 end
		for _, c in ipairs(cols) do if math.abs(get(c)) > 0.004 then any = true end end
		if any then
			n = n + 1
			if n % 2 == 1 then Bar(18, y - 1, W - 36, ROW, 1, 1, 1, 0.045) end
			Text(12, 22, y, LEFT - 8, s[2], 0.8, 0.78, 0.72)
			for i, c in ipairs(cols) do
				local v = get(c)
				local d = mine and c ~= mine and not c.stays and v - get(mine) or 0
				Text(12, LEFT + 18 + (i - 1) * COL, y, COL - 10, (v == 0 and "|cff6f6a60-|r" or Num(v, s[3])) .. (s[1] ~= "speed" and math.abs(d) > 0.004 and ("   %s%s%s|r"):format(Color(d), d > 0 and "+" or "", Num(d, s[3])) or ""))
			end
			y = y + ROW
		end
	end
	local dear
	for _, c in ipairs(cols) do dear = dear or c.price end
	if dear then
		n = n + 1
		if n % 2 == 1 then Bar(18, y - 1, W - 36, ROW, 1, 1, 1, 0.045) end
		Text(12, 22, y, LEFT - 8, "Price", 0.8, 0.78, 0.72)
		for i, c in ipairs(cols) do Text(12, LEFT + 18 + (i - 1) * COL, y, COL - 10, c.price or "") end
		y = y + ROW
	end
	-- effects and enchants
	local most = 0
	for i, c in ipairs(cols) do
		local at, x = y + 5, LEFT + 18 + (i - 1) * COL
		local function line(t, r, g, b)
			local f = Text(11, x, at, COL - 12, t, r, g, b, nil, true)
			f:SetHeight(0)
			at = at + math.max(13, f:GetStringHeight() or 13) + 3
		end
		-- What each thing does and what enchant is on it; for one you do not have, the best one it was counted with.
		for n, w in ipairs({ c.item, c.item and c.item.second }) do
			if c.item.second then
				if n == 2 then at = at + 5 end
				local q = ns.QUALITY[Quality(w)] or ns.QUALITY[1]
				line(w.name or "?", q[1], q[2], q[3])
			end
			for _, t in ipairs(Effects(w)) do line(t, 0.45, 0.85, 0.45) end
			local e = c.worn and w.ench and ns.Enchant(w.ench)
			local name = e and e.name or not c.worn and c.enchants and c.enchants[n]
			if name then line("Enchant: " .. name, 0.45, 0.72, 1) end
		end
		if c.note then
			local f = Text(11, x, at, COL - 12, c.note, 0.9, 0.86, 0.75, nil, true)
			f:SetHeight(0)
			at = at + math.max(13, f:GetStringHeight() or 13) + 3
		end
		most = math.max(most, at)
	end
	if most > y + 5 then Text(12, 22, y + 5, LEFT - 8, "Effects", 0.8, 0.78, 0.72) end
	y = math.max(most, y) + 2
	for _, c in ipairs(cols) do if c.shade then c.shade:SetHeight(math.max(1, y - (22 + 26 + (#heads - 1) * 18 + 5))) end end
	if foot and #foot > 0 then
		Bar(18, y, W - 36, 1, m[1], m[2], m[3], 0.8)
		y = y + 6
		for _, l in ipairs(foot) do
			local f = Text(12, 20, y, W - 40, l[1], l[2] or 0.75, l[3] or 0.73, l[4] or 0.67, nil, true)
			f:SetHeight(0)
			y = y + math.max(14, f:GetStringHeight() or 14) + 3
		end
	end
	for i = used + 1, #texts do texts[i]:Hide() end
	for i = filled + 1, #fills do fills[i]:Hide() end
	box:SetSize(W, y + 16)
	Place(from)
	box:Show()
end

function ns.HideVersus() if box then box:Hide() end end
