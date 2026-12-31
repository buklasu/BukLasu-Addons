-- The shopping window.
local ADDON, ns = ...
local Text, Fill = ns.Text, ns.Fill

local W, H, INNER = 780, 700, 700
local win, list, tab
local rows, heads = {}, {}

-- What is on the screen: closed parts and hidden ones left out, and done ones if asked.
function ns.Shown(plan)
	local out = {}
	for _, s in ipairs(ns.SECTIONS) do
		if not plan.char.hide["#" .. s[1]] then
			for _, row in ipairs(plan.rows) do
				if row.section == s[1] and not (ns.db.left and row.ready) then out[#out + 1] = row end
			end
		end
	end
	return out
end

---------------------------------------------------------------
-- One line of the list
---------------------------------------------------------------
local function Tooltip(self)
	local row = self:GetParent().row or self.row
	if not row then return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	if row.kind == "enchant" then
		GameTooltip:SetText(row.name, 1, 0.82, 0.12)
		if row.skill > 0 then GameTooltip:AddLine("The enchanter needs skill " .. row.skill .. ".", 0.95, 0.95, 0.95, true) end
		GameTooltip:AddLine("Buy the materials below and have it made. The line is ticked off when the item you wear has an enchant.", 0.8, 0.8, 0.75, true)
	else
		GameTooltip:SetHyperlink("item:" .. row.id)
	end
	if row.wear then GameTooltip:AddLine("Now worn: " .. (row.wear.name or "?") .. (row.wear.enchanted and " (enchanted)" or ""), 0.6, 0.85, 1, true) end
	if row.away then GameTooltip:AddLine("Not at the auction house at the last price update.", 1, 0.5, 0.3, true) end
	if row.dear then GameTooltip:AddLine("Dearer than your Economy limit.", 1, 0.5, 0.3, true) end
	if row.coming > 0 then GameTooltip:AddLine(("Bought, still in the mail: %d"):format(row.coming), 1, 0.82, 0.2, true) end
	GameTooltip:AddLine("Click: find it at the auction house", 0.5, 0.9, 0.5)
	GameTooltip:AddLine("Right click: do not show it again", 0.7, 0.68, 0.62)
	GameTooltip:Show()
end

local function MakeRow()
	local f = CreateFrame("Button", nil, list.page)
	f:SetSize(INNER, 40)
	f:RegisterForClicks("LeftButtonUp", "RightButtonUp")
	f.back = Fill(f, "BACKGROUND", 0, 0, 0, 0.26)
	f.back:SetPoint("TOPLEFT", 0, -1)
	f.back:SetPoint("BOTTOMRIGHT", 0, 1)
	f.glow = Fill(f, "BACKGROUND", 1, 0.82, 0.12, 0.1, 1)
	f.glow:SetAllPoints(f.back)
	f.glow:Hide()
	f.mark = Fill(f, "ARTWORK", 1, 0.82, 0.12, 1)
	f.mark:SetPoint("TOPLEFT", 0, -1)
	f.mark:SetPoint("BOTTOMLEFT", 0, 1)
	f.mark:SetWidth(3)
	f.check = ns.Check(f, 22, function() if f.row.ready or IsShiftKeyDown() then ns.Tick(f.row) else ns.ToggleRow(f.row) end end)
	ns.Tip(f.check, "To buy", "Ticked: it is searched for and copied for TSM. Unticked: left out.", "Shift+click: I have it already, bought by hand.", "A green tick alone: you have it.")
	f.icon = ns.Icon(f, 34)
	f.name = Text(f, 14)
	f.note = Text(f, 11, nil, 0.8, 0.78, 0.72)
	f.count = Text(f, 13)
	f.count:SetPoint("CENTER", f, "RIGHT", -205, 0)
	f.less = ns.Button(f, "-", 22, function() if f.row.kind == "gear" then ns.Pick(f.row, -1) else ns.Want(f.row, IsShiftKeyDown() and -5 or -1) end end, 14, 22)
	f.less:SetPoint("CENTER", f, "RIGHT", -249, 0)
	f.more = ns.Button(f, "+", 22, function() if f.row.kind == "gear" then ns.Pick(f.row, 1) else ns.Want(f.row, IsShiftKeyDown() and 5 or 1) end end, 14, 22)
	f.more:SetPoint("CENTER", f, "RIGHT", -161, 0)
	f.price = Text(f, 13)
	f.price:SetPoint("RIGHT", -66, 0)
	f.price:SetJustifyH("RIGHT")
	f.find = ns.Button(f, "Find", 48, function() ns.Find(f.row) end, 12, 24)
	f.find:SetPoint("RIGHT", -6, 0)
	f:SetScript("OnEnter", function(self) f.glow:Show() Tooltip(self) end)
	f:SetScript("OnLeave", function() f.glow:Hide() GameTooltip:Hide() end)
	f:SetScript("OnClick", function(_, button)
		if button == "RightButton" then ns.Hide(f.row) GameTooltip:Hide()
		elseif IsModifiedClick("CHATLINK") and f.row.id then
			local link = select(2, C_Item.GetItemInfo(f.row.id))
			if link then HandleModifiedItemClick(link) end
		else ns.Find(f.row) end
	end)
	return f
end

local function FillRow(f, row, y)
	f.row = row
	local mat = row.kind == "mat"
	local indent = mat and 34 or 0
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", indent, -y)
	f:SetSize(INNER - indent, mat and 32 or 40)
	f.check:ClearAllPoints()
	f.check:SetPoint("LEFT", 10, 0)
	f.check.Set(not row.skip, row.part, row.ready)
	f.icon:SetSize(mat and 24 or 34, mat and 24 or 34)
	f.icon:ClearAllPoints()
	f.icon:SetPoint("LEFT", 42, 0)
	f.icon.tex:SetTexture(row.icon)
	local q = ns.QUALITY[row.q] or ns.QUALITY[1]
	f.icon.color(q, row.q > 1 and 0.9 or 0.35)
	f.name:ClearAllPoints()
	f.note:ClearAllPoints()
	local left = mat and 74 or 86
	f.name:SetPoint("TOPLEFT", left, mat and -4 or -6)
	f.name:SetWidth(INNER - indent - left - 270)
	f.name:SetWordWrap(false)
	f.name:SetText(row.name)
	f.name:SetTextColor(q[1], q[2], q[3])
	f.note:SetPoint("TOPLEFT", left, mat and -18 or -23)
	f.note:SetWidth(INNER - indent - left - 270)
	f.note:SetWordWrap(false)
	f.note:SetText(row.note)
	f:SetAlpha(row.kind == "soon" and 0.8 or 1)
	local dim = row.ready and 0.55 or row.skip and 0.4 or 1
	f.name:SetAlpha(dim) f.note:SetAlpha(dim) f.icon:SetAlpha(dim)
	f.mark:SetShown(ns.found == row.key)

	local gear, enchant = row.kind == "gear", row.kind == "enchant"
	f.less:SetShown(row.kind == "supply" or row.kind == "soon" or gear and row.of > 1)
	f.more:SetShown(f.less:IsShown())
	f.less.text:SetText(gear and "<" or "-")
	f.more.text:SetText(gear and ">" or "+")
	if gear then
		f.count:SetText(row.of > 1 and ("|cffb8b2a4%d of %d|r"):format(row.at, row.of) or "")
	elseif enchant then
		f.count:SetText("")
	else
		local got = math.min(row.have + row.coming, 999)
		f.count:SetText(("%s%d|r / %d"):format(got >= row.need and "|cff7fe07f" or got > 0 and "|cffffd100" or "|cffff7a5c", got, row.need))
	end
	if row.ready then
		f.price:SetText(row.kind == "gear" and row.have > 0 and "|cff7fe07fin bags: wear it|r" or row.kind == "enchant" and row.have == 0 and "|cff7fe07fready to enchant|r"
			or row.have < row.need and "|cffffd100in the mail|r" or "|cff7fe07fdone|r")
	elseif enchant then
		f.price:SetText(row.cost and ns.Money(row.cost) or row.skip and "" or "|cff8c887fno price|r")
	elseif row.price then
		f.price:SetText((row.away and "|cffff9a5c~|r" or "") .. ns.Money(row.price * math.max(1, row.missing)))
	else
		f.price:SetText("|cff8c887fno price|r")
	end
	f.find:SetShown(not row.ready)
	f.price:ClearAllPoints()
	f.price:SetPoint("RIGHT", row.ready and -10 or -66, 0)
	f:Show()
	return mat and 32 or 41
end

local function MakeHead()
	local h = CreateFrame("Button", nil, list.page)
	h:SetSize(INNER, 28)
	h.check = ns.Check(h, 22, function() ns.ToggleSection(h.key) end)
	h.check:SetPoint("LEFT", 10, 1)
	ns.Tip(h.check, "The whole part", "Ticks or unticks everything in it. Only what is ticked is searched for and copied.")
	h.arrow = Text(h, 13)
	h.arrow:SetPoint("LEFT", 44, 0)
	h.name = Text(h, 15)
	h.name:SetPoint("LEFT", 60, 0)
	h.state = Text(h, 12, nil, 0.8, 0.78, 0.72)
	h.state:SetPoint("RIGHT", -8, 0)
	local line = Fill(h, "ARTWORK", 1, 1, 1, 1)
	line:SetPoint("BOTTOMLEFT") line:SetPoint("BOTTOMRIGHT") line:SetHeight(1)
	ns.Paint(function(a, m) h.name:SetTextColor(a[1], a[2], a[3]) h.arrow:SetTextColor(a[1], a[2], a[3]) line:SetColorTexture(m[1], m[2], m[3], 0.8) end)
	h:SetScript("OnClick", function()
		local hide = ns.Who().hide
		hide["#" .. h.key] = not hide["#" .. h.key] or nil
		ns.Changed()
	end)
	ns.Tip(h, "Click to open or close", "A closed part is not counted and not searched for.")
	h.copy = ns.Button(h, "Copy for TSM", 104, function() ns.CopyAll(h.key) end, 12, 22)
	h.copy:SetPoint("RIGHT", -2, 1)
	ns.Tip(h.copy, "Copy for TSM", "One text with what is missing in this part only, to paste into TSM's Shopping search.")
	return h
end

---------------------------------------------------------------
-- Drawing it all
---------------------------------------------------------------
local function Draw()
	local char = ns.Who()
	local plan = ns.GetPlan(char)
	local shown = ns.Shown(plan)
	local level, mode, build = ns.Level(char), ns.Mode(char), ns.Build(char)
	win.who.text:SetText(ns.ClassColor(char.class, char.name))
	win.build.text:SetText(build.name)
	win.level:SetText(("Level %d%s"):format(level, (ns.ahead or 0) > 0 and "  |cff7fd4ff(plan)|r" or ""))
	win.eco.Set(mode == "eco")
	win.max.Set(mode == "max")
	win.left.Set(ns.db.left or false)

	local n, used, y = 0, 0, 0
	for _, s in ipairs(ns.SECTIONS) do
		local by = plan.by[s[1]]
		if by and by.rows > 0 then
			used = used + 1
			local h = heads[used] or MakeHead()
			heads[used] = h
			h.key = s[1]
			local closed = char.hide["#" .. s[1]]
			h:ClearAllPoints()
			h:SetPoint("TOPLEFT", 0, -y)
			h.arrow:SetText(closed and "+" or "-")
			h.name:SetText(s[2])
			h.state:SetText(s[1] == "soon" and "not counted" or closed and "closed" or by.all == 0 and "nothing ticked" or ("%d of %d ready%s"):format(by.ready, by.all, by.cost > 0 and "   " .. ns.Money(by.cost) or ""))
			local on, all = ns.Wanted(s[1])
			h.check.Set(on > 0, on > 0 and on < all, all == 0)
			local buy = #ns.ToBuy(s[1]) > 0
			h.copy:SetShown(buy)
			h.state:ClearAllPoints()
			h.state:SetPoint("RIGHT", buy and -116 or -8, 0)
			h:Show()
			y = y + 32
			for _, row in ipairs(shown) do
				if row.section == s[1] then
					n = n + 1
					rows[n] = rows[n] or MakeRow()
					y = y + FillRow(rows[n], row, y)
				end
			end
			y = y + 10
		end
	end
	for i = n + 1, #rows do rows[i]:Hide() end
	for i = used + 1, #heads do heads[i]:Hide() end
	list.Fit(y)

	local part = plan.all > 0 and plan.ready / plan.all or 1
	win.bar:SetWidth(math.max(1, (INNER - 2) * part))
	win.bar:SetColorTexture(0.9 - 0.62 * part, 0.42 + 0.3 * part, 0.16, 0.9)
	win.done:SetText(("%d of %d ready"):format(plan.ready, plan.all))
	local gold = ns.Me().gold or 0
	win.cost:SetText(("Left to buy: %s%s     You have: %s"):format(ns.Money(plan.cost), plan.unknown > 0 and (" + %d without a price"):format(plan.unknown) or "",
		(gold < plan.cost and "|cffff7a5c" or "") .. ns.Money(gold)))
	local away = 0
	for key in pairs(char.hide) do if type(key) ~= "string" or key:sub(1, 1) ~= "#" then away = away + 1 end end
	win.hidden:SetShown(away > 0)
	win.hidden.text:SetText(("Bring back %d hidden"):format(away))
	win.tsm:SetText(ns.HasTSM() and "" or "|cffff9a5cTradeSkillMaster is not loaded: no prices, and not known what is for sale|r")
end

local function Characters()
	local out = {}
	for key, c in pairs(ns.db.chars) do
		if c.name then out[#out + 1] = { ("%s  |cffb8b2a4%d|r"):format(ns.ClassColor(c.class, c.name), c.level), function() ns.View(key) end, key == ns.view, c.level } end
	end
	table.sort(out, function(a, b) return a[4] > b[4] end)
	for _, class in ipairs(ns.CLASSORDER) do
		out[#out + 1] = { ("%s  |cffb8b2a4class|r"):format(ns.ClassColor(class, ns.CLASSNAMES[class])), function() ns.ViewClass(class) end, ns.view == class }
	end
	return out
end

ns.Characters = Characters

local function Builds()
	local char, out = ns.Who(), {}
	for _, b in ipairs(ns.CLASSES[char.class].builds) do
		for _, h in ipairs(b.hands) do
			local word = h == "2h" and "two-hander" or h == "dual" and "two weapons" or h == "shield" and "shield" or "off hand item"
			out[#out + 1] = { #b.hands > 1 and ("%s, %s"):format(b.name, word) or b.name, function() char.build, char.style, char.pick = b.id, h, {} ns.Changed() ns.RefreshRotation() ns.SetTalentPlan(char) end,
				ns.Build(char) == b and ns.Style(char) == h }
		end
	end
	return out
end

ns.Builds = Builds

-- What the choice of gear counts with, the weightiest first.
local WORDS = { dps = "weapon damage per second", str = "Strength", agi = "Agility", sta = "Stamina", int = "Intellect", spi = "Spirit", ap = "attack power", sp = "spell power", heal = "healing",
	crit = "1% crit", hit = "1% hit", dodge = "1% dodge", parry = "1% parry", block = "1% block", def = "defense", mp5 = "mana per 5 sec", rdps = "ranged damage per second" }
function ns.WhyTip(frame)
	frame:HookScript("OnEnter", function(self)
		local char = ns.Who()
		local build = ns.Build(char)
		local list = {}
		for k, v in pairs(ns.Weights(char, ns.Level(char))) do if WORDS[k] then list[#list + 1] = { WORDS[k], v } end end
		table.sort(list, function(a, b) if a[2] ~= b[2] then return a[2] > b[2] end return a[1] < b[1] end)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(build.name .. ": what one point is worth", 1, 0.82, 0.12)
		for i = 1, math.min(9, #list) do GameTooltip:AddLine(("%s: %s"):format(list[i][1], tostring(list[i][2])), 0.95, 0.95, 0.95) end
		GameTooltip:AddLine(ns.Level(char) >= 60 and "Level 60, from fight simulators." or build.role == "heal" and "At your level, for healing dungeons, from a fight simulator." or build.role == "tank" and "At your level, for tanking dungeons, from a fight simulator."
			or "At your level, for questing alone, from a fight simulator.", 0.7, 0.68, 0.62, true)
		GameTooltip:AddLine("Click to change the build." .. (char == ns.Me() and AllClassPlanDB and " Your talent plan in AllClassPlan changes with it." or ""), 0.5, 0.9, 0.5, true)
		GameTooltip:Show()
	end)
	frame:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

local TABS = { { "guide", "Guide" }, { "talents", "Talents" }, { "rotation", "Rotation" }, { "bars", "Bars" }, { "shop", "Shopping" }, { "options", "Options" } }

local function Create()
	win = ns.Window("BukLasuShoppingFrame", W, H, 0.5, true)
	CreateFrame("Button", nil, win, "UIPanelCloseButton"):SetPoint("TOPRIGHT", -10, -10)
	local bag = ns.Icon(win, 40)
	bag:SetPoint("TOPLEFT", 36, -26)
	bag.tex:SetTexture(ns.LOGO)
	bag.tex:SetTexCoord(0, 1, 0, 1)
	win.logo = bag.tex
	ns.Paint(function(_, m) bag.color(m, 1) end)
	local title = Text(win, 18, ns.NAME)
	win.title = title
	title:SetPoint("TOPLEFT", 84, -30)
	ns.Paint(function(a) title:SetTextColor(a[1], a[2], a[3]) end)
	local small = Text(win, 11, "BukLasu", 0.62, 0.6, 0.55)
	small:SetPoint("TOPLEFT", 85, -52)

	win.tabs = {}
	for i, t in ipairs(TABS) do
		local b = ns.Button(win, t[2], 88, function() ns.Open(t[1]) end, 13, 30)
		b:SetPoint("TOPRIGHT", -44 - (#TABS - i) * 92, -36)
		win.tabs[t[1]] = b
	end

	-- Shopping
	local shop = CreateFrame("Frame", nil, win)
	shop:SetAllPoints()
	win.shop = shop
	win.who = ns.Button(shop, "", 150, function(b) ns.Drop(b, Characters()) end)
	win.who:SetPoint("TOPLEFT", 36, -80)
	ns.Tip(win.who, "Whose list", "Shop on your main one for any other character. Each has its own list once you logged in on it. Below them is every class, also one you do not play yet: set its level with < and >.")
	win.build = ns.Button(shop, "", 150, function(b) ns.Drop(b, Builds()) end)
	win.build:SetPoint("LEFT", win.who, "RIGHT", 6, 0)
	ns.WhyTip(win.build)
	local down = ns.Button(shop, "<", 24, function() ns.Step(-1) end)
	down:SetPoint("LEFT", win.build, "RIGHT", 12, 0)
	win.level = Text(shop, 14)
	win.level:SetPoint("LEFT", down, "RIGHT", 0, 0)
	win.level:SetWidth(116)
	win.level:SetJustifyH("CENTER")
	local up = ns.Button(shop, ">", 24, function() ns.Step(1) end)
	up:SetPoint("LEFT", down, "RIGHT", 116, 0)
	ns.Tip(up, "Plan ahead", "Shows what to buy for a later level.")
	win.max = ns.Button(shop, "Max", 82, function() ns.Who().mode = "max" ns.Who().pick = {} ns.Changed() end)
	win.max:SetPoint("TOPRIGHT", -44, -80)
	ns.Tip(win.max, "Max", "The strongest things, whatever they cost, and all the extra elixirs, scrolls and enchants.")
	win.eco = ns.Button(shop, "Economy", 92, function() ns.Who().mode = "eco" ns.Who().pick = {} ns.Changed() end)
	win.eco:SetPoint("RIGHT", win.max, "LEFT", -4, 0)
	ns.Tip(win.eco, "Economy", "The most power for your gold: only the main things, and nothing above the limit for your level.")

	local track = CreateFrame("Frame", nil, shop)
	track:SetSize(INNER, 20)
	track:SetPoint("TOPLEFT", 36, -114)
	Fill(track, "BACKGROUND", 0, 0, 0, 0.6):SetAllPoints()
	local edge = ns.Border(track)
	ns.Paint(function(_, m) edge(m, 0.9) end)
	win.bar = Fill(track, "BACKGROUND", 0.3, 0.7, 0.2, 0.9, 1)
	win.bar:SetPoint("TOPLEFT", 1, -1)
	win.bar:SetPoint("BOTTOMLEFT", 1, 1)
	win.done = Text(track, 12)
	win.done:SetPoint("CENTER")
	win.cost = Text(shop, 13)
	win.cost:SetPoint("TOPLEFT", 38, -142)
	win.left = ns.Button(shop, "Only what is missing", 160, function() ns.db.left = not ns.db.left ns.Changed() end, 12, 22)
	win.left:SetPoint("TOPRIGHT", -44, -139)

	list = ns.Scroll(shop, INNER)
	list:SetPoint("TOPLEFT", 36, -168)
	list:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -W + 36 + INNER, 68)

	local next = ns.Button(shop, "Find next", 140, ns.FindNext, 14, 30)
	next:SetPoint("BOTTOMLEFT", 36, 28)
	ns.Tip(next, "Find next", "Goes to the next missing thing on the list and searches for it at the auction house.")
	local all = ns.Button(shop, "Copy all for TSM", 160, function() ns.CopyAll() end, 14, 30)
	all:SetPoint("LEFT", next, "RIGHT", 8, 0)
	ns.Tip(all, "Copy all for TSM", "One text with everything missing in the open parts, to paste into TSM's Shopping search.")
	win.hidden = ns.Button(shop, "", 160, function()
		local hide = ns.Who().hide
		for key in pairs(hide) do if type(key) ~= "string" or key:sub(1, 1) ~= "#" then hide[key] = nil end end
		ns.Changed()
	end, 12, 30)
	win.hidden:SetPoint("BOTTOMRIGHT", -44, 28)
	win.tsm = Text(shop, 11)
	win.tsm:SetPoint("LEFT", all, "RIGHT", 12, 0)
	win.tsm:SetWidth(170)

	-- The other pages are made by their own files.
	for _, key in ipairs({ "guide", "talents", "rotation", "bars", "options" }) do
		local f = CreateFrame("Frame", nil, win)
		f:SetAllPoints()
		f:Hide()
		win[key] = f
	end
	ns.MakeGuide(win.guide, INNER)
	ns.MakeTalents(win.talents, INNER)
	ns.MakeRotation(win.rotation, INNER)
	ns.MakeBars(win.bars, INNER)
	ns.MakeOptions(win.options, INNER)
end

function ns.Refresh()
	if not win or not win:IsShown() then return end
	if tab == "shop" then Draw() elseif tab == "rotation" then ns.DrawRotation() elseif tab == "guide" then ns.DrawGuide() elseif tab == "talents" then ns.DrawTalents()
	elseif tab == "bars" then ns.DrawBars() else ns.DrawOptions() end
end

function ns.Open(which)
	if not ns.Me() then return end
	if not win then Create() end
	tab = which or tab or "guide"
	for _, t in ipairs(TABS) do
		win[t[1]]:SetShown(t[1] == tab)
		win.tabs[t[1]].Set(t[1] == tab)
	end
	if not win:IsShown() then
		ns.Repaint()
		win.Size(ns.db.scale)
		if ns.atHouse and not (ns.db.places and ns.db.places.BukLasuShoppingFrame) then -- beside the auction house, not over it
			win:ClearAllPoints()
			win:SetPoint("RIGHT", UIParent, "RIGHT", -14 / win:GetScale(), 0)
		end
		win:Show()
	end
	ns.Refresh()
end
function ns.Close() if win then win:Hide() end end
function ns.Resize() if win then win.Size(ns.db.scale) end end
function ns.Toggle(which)
	if win and win:IsShown() then ns.Close() else ns.Open(type(which) == "string" and which ~= "" and which or nil) end
end

SLASH_BUKLASUSHOPPING1 = "/shop"
SLASH_BUKLASUSHOPPING2 = "/bshop"
SLASH_BUKLASUSHOPPING3 = "/path"
SlashCmdList.BUKLASUSHOPPING = function(msg)
	msg = (msg or ""):lower():match("%a+")
	ns.Toggle(({ guide = 1, talents = 1, rotation = 1, bars = 1, options = 1, shop = 1 })[msg or ""] and msg or nil)
end

function ns.CreateIcon()
	local feed = LibStub("LibDataBroker-1.1"):NewDataObject(ADDON, {
		type = "launcher", label = ns.NAME, icon = ns.LOGO,
		OnClick = function(_, button) if button == "RightButton" then ns.Toggle("shop") else ns.Toggle("guide") end end,
		OnTooltipShow = function(tip)
			local plan = ns.GetPlan(ns.Me())
			tip:SetText("BukLasu " .. ns.NAME, 1, 0.82, 0.12)
			tip:AddLine(plan.missing > 0 and ("%d things to buy, %s"):format(plan.missing, ns.Money(plan.cost)) or "Everything is bought", 0.95, 0.95, 0.95)
			tip:AddLine("Left click: guide. Right click: shopping", 0.7, 0.68, 0.62)
		end,
	})
	if feed then LibStub("LibDBIcon-1.0"):Register(ADDON, feed, ns.db.icon) end
end
