-- Every weapon of a level side by side: how it comes, and with the enchant you choose, against the one you hold.
local _, ns = ...

local W, INNER = 860, 780
local win, view, head, hand, chip, about, page
local rows = {}

local function Pct(v)
	if not v then return "|cff7fe07fempty slot|r" end
	if v > 500 then return "|cff7fe07ffar better|r" end
	return ("%s%+.0f%%|r"):format(v >= 0.5 and "|cff7fe07f" or v <= -0.5 and "|cffff7a5c" or "|cffb8b2a4", v)
end

local AT = { name = 48, dps = 262, speed = 336, proc = 386, bare = 536, with = 606, why = 676 }

local function MakeRow()
	local f = CreateFrame("Button", nil, view.page)
	f:SetSize(INNER, 38)
	f:RegisterForClicks("LeftButtonUp")
	f.back = ns.Fill(f, "BACKGROUND", 0, 0, 0, 0.26)
	f.back:SetPoint("TOPLEFT", 0, -1)
	f.back:SetPoint("BOTTOMRIGHT", 0, 1)
	f.glow = ns.Fill(f, "BACKGROUND", 1, 0.82, 0.12, 0.1, 1)
	f.glow:SetAllPoints(f.back)
	f.glow:Hide()
	f.icon = ns.Icon(f, 30)
	f.icon:SetPoint("LEFT", 6, 0)
	for key, x in pairs(AT) do
		f[key] = ns.Text(f, key == "name" and 13 or 12)
		f[key]:SetPoint("LEFT", x, 0)
		f[key]:SetWordWrap(false)
	end
	f.name:SetWidth(AT.dps - AT.name - 8)
	f.proc:SetWidth(AT.bare - AT.proc - 8)
	f.why:SetWidth(INNER - AT.why - 4)
	f:SetScript("OnEnter", function(self)
		self.glow:Show()
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		if self.link then GameTooltip:SetHyperlink(self.link) end
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function(self) self.glow:Hide() GameTooltip:Hide() end)
	f:SetScript("OnClick", function(self) if self.c then ns.Find({ kind = "gear", id = self.c.item.id, name = self.c.item.name }) end end)
	return f
end

local function Put(n, y, icon, q, name, dps, speed, proc, bare, with, why, wr, wg, wb)
	local f = rows[n] or MakeRow()
	rows[n] = f
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", 0, -y)
	f.icon.tex:SetTexture(icon)
	local c = ns.QUALITY[q] or ns.QUALITY[1]
	f.icon.color(c, 0.9)
	f.name:SetText(name)
	f.name:SetTextColor(c[1], c[2], c[3])
	f.dps:SetText(dps) f.speed:SetText(speed) f.proc:SetText(proc) f.bare:SetText(bare) f.with:SetText(with) f.why:SetText(why)
	f.why:SetTextColor(wr, wg, wb)
	f:Show()
	return f
end

local function ProcText(p)
	if not p then return "|cff8c887f-|r" end
	if p.stats.dps then return ("|cff73b8ff+%.1f %s|r"):format(p.stats.dps, p.name) end
	local parts = {}
	for k, v in pairs(p.stats) do if k ~= "pen" then parts[#parts + 1] = ("+%.0f %s"):format(v, k == "str" and "Strength" or k == "agi" and "Agility" or k == "ap" and "attack power" or k == "ar" and "armor" or k) end end
	return "|cff73b8ff" .. (parts[1] and parts[1] .. " " or "") .. p.name .. (p.known and "" or "?") .. "|r"
end

local function Draw()
	local char = ns.Who()
	head()
	local hands = ns.WeaponHands(char)
	local ok
	for _, h in ipairs(hands) do if h[1] == hand then ok = h end end
	if not ok then ok = hands[1] hand = ok[1] end
	page.hand.text:SetText(ok[2])
	page.hand:SetShown(#hands > 1)
	local list, mine, now, w = ns.WeaponTable(char, hand)
	local first = list[1]
	local name = char.with == 0 and "none" or first and first.ench and first.ench.name or "none"
	chip.text:SetText("Enchant: " .. name)
	local n, y = 0, 0
	if mine then
		n = 1
		local e, p = mine.ench and ns.Enchant(mine.ench), ns.Proc(mine.id)
		local f = Put(1, 0, mine.icon, 2, mine.name or "?", ("%.1f dps"):format(mine.stats and mine.stats.dps or 0), mine.speed and ("%.2f"):format(mine.speed) or "", ProcText(p), "", e and "|cff73b8ff" .. e.name .. "|r" or "|cffb8b2a4no enchant|r", "", 0.6, 0.85, 1)
		f.with:SetWidth(170)
		f.why:SetText("")
		f.bare:SetText("|cff99d9ffyours|r")
		f.link, f.c = mine.link, nil
		f.back:SetColorTexture(0.35, 0.28, 0.08, 0.35)
		y = 46
	end
	for _, c in ipairs(list) do
		n = n + 1
		local i = c.item
		local f = Put(n, y, i.icon, i.q, i.name, ("%.1f dps"):format(i.stats.dps or 0), ("%.2f"):format(i.speed), ProcText(c.proc), mine and Pct(c.bare) or ("%.0f%%"):format(c.share), not c.ench and "" or mine and Pct(c.gain) or ("%.0f%%"):format(c.shareWith), c.why or c.price and ns.Money(c.price) or "", c.good and 0.9 or 1, c.good and 0.88 or 0.6, c.good and 0.82 or 0.3)
		f.with:SetWidth(66)
		f.link, f.c = "item:" .. i.id, c
		f.back:SetColorTexture(0, 0, 0, 0.26)
		y = y + 38
	end
	for i = n + 1, #rows do rows[i]:Hide() end
	about:SetText(mine and "Percent against the weapon you hold, as it is now with its enchant. Blue: what the weapon does by itself." or "Percent of the best weapon on this list. Blue: what the weapon does by itself, on average each second.")
	view.Fit(math.max(1, y))
end

local function PickEnchant(b)
	local char = ns.Who()
	local list = ns.WeaponTable(char, hand)
	local item = list[1] and list[1].item
	local out = { { "No enchant", function() char.with = 0 ns.Changed() end, char.with == 0 },
		{ "Mine, or the best one", function() char.with = nil ns.Changed() end, char.with == nil } }
	if item then
		local keep = char.with
		char.with = nil
		local _, all = ns.WithEnchant(char, item, ns.Weights(char, ns.Level(char)), hand)
		char.with = keep
		for i, e in ipairs(all or {}) do
			if i > 9 then break end
			local worth = e.sim and ("+%.1f%% damage"):format(e.sim) or e.dps > 0 and ("+%.1f dps"):format(e.dps) or ("+%.0f points"):format(e.score)
			out[#out + 1] = { ("%s  |cff7fe07f%s|r"):format(e.name, worth), function() char.with = e.id ns.Changed() end, char.with == e.id }
		end
	end
	ns.Drop(b, out)
end
ns.PickEnchant = PickEnchant

function ns.DrawWeapons() if win and win:IsShown() then Draw() end end

function ns.OpenWeapons()
	if not win then
		win = ns.Window("BukLasuPathWeapons", W, 700, 0.5, true)
		win:SetFrameStrata("DIALOG")
		CreateFrame("Button", nil, win, "UIPanelCloseButton"):SetPoint("TOPRIGHT", -10, -10)
		local title = ns.Text(win, 18, "Weapons for your level")
		title:SetPoint("TOPLEFT", 38, -34)
		ns.Paint(function(a) title:SetTextColor(a[1], a[2], a[3]) end)
		page = CreateFrame("Frame", nil, win)
		page:SetAllPoints()
		head = ns.Header(page)
		chip = ns.Button(page, "", 250, PickEnchant)
		chip:SetPoint("TOPRIGHT", -44, -80)
		ns.Tip(chip, "Enchant", "Which enchant the second column counts with, on every weapon of the list. The best for your build stands first.")
		page.hand = ns.Button(page, "", 116, function(b)
			local out = {}
			for _, h in ipairs(ns.WeaponHands(ns.Who())) do out[#out + 1] = { h[2], function() hand = h[1] Draw() end, h[1] == hand } end
			ns.Drop(b, out)
		end)
		page.hand:SetPoint("BOTTOMRIGHT", chip, "TOPRIGHT", 0, 6)
		for key, text in pairs({ name = "Weapon", dps = "Damage", speed = "Speed", proc = "By itself", bare = "As it is", with = "Enchanted", why = "Price" }) do
			local t = ns.Text(page, 11, text, 0.72, 0.7, 0.64)
			t:SetPoint("TOPLEFT", 36 + AT[key], -114)
		end
		view = ns.Scroll(page, INNER)
		view:SetPoint("TOPLEFT", 36, -130)
		view:SetPoint("BOTTOMRIGHT", -W + 36 + INNER, 56)
		about = ns.Text(page, 11, "", 0.72, 0.7, 0.64)
		about:SetPoint("BOTTOMLEFT", 40, 32)
	end
	hand = hand or "dps"
	if win:IsShown() then win:Hide() return end
	win.Size(ns.db.scale)
	win:Show()
	Draw()
end
