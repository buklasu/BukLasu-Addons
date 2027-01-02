-- The shopping window.
local ADDON, ns = ...
local Text, Fill = ns.Text, ns.Fill

local W, H, INNER = 780, 700, 700
local win, list, tab
local rows, heads, others = {}, {}, {}
local unfolded = {}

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
-- A piece of gear against what you wear, and against the one chosen on the list when the mouse is on another.
local hover
local function Beside(frame, row, at)
	hover = frame
	local char, ask = ns.Who(), row.ask
	local c, pick = row.list[at], row.list[row.at]
	local price = c.price and ns.Money(c.price) or nil
	local worn = next(char.worn) ~= nil
	local heads, cols, foot = {}, {}, {}
	local best, b, had, plus, second = ns.Worth(char, row.key, row.place, c.item.id)
	if worn and best then
		heads = ns.Answers(char, best, b, had, plus, second, foot)
		if at ~= row.at and c.percent and pick.percent then heads[#heads + 1] = { "Against the one chosen on the list", c.percent - pick.percent, true } end
	elseif worn then heads[1] = { "Against yours", row.now > 0 and (c.score / row.now - 1) * 100 or "|cff7fe07fbetter|r" }
	else heads[1] = { "Against the best of these", at == 1 and "|cff7fe07fthe best|r" or (c.score / math.max(0.01, row.list[1].score) - 1) * 100 } end
	local function column(title, x, in_best, own)
		if not in_best then return { title = title, item = x.item, price = own } end
		local item, enchants, cost = ns.Together(worn and best or { BestEnch = best.BestEnch }, in_best)
		return { title = title, item = item, enchants = enchants, price = item.second and cost or own }
	end
	local two = worn and best and best.partner
	cols[1] = column(two and "These two together" or at == row.at and "On the list" or ("%d of %d"):format(at, #row.list), c, best and b, price or "|cff8c887fno price|r")
	if at ~= row.at then cols[2] = column("Chosen now", pick, best and select(2, ns.Worth(char, row.key, row.place, pick.item.id)), pick.price and ns.Money(pick.price)) end
	-- Two rings or trinkets: both are shown, the last is the weaker one that would go.
	if worn and row.twin then cols[#cols + 1] = { title = "You wear, stays", item = row.twin, worn = true, stays = true } end
	if worn then cols[#cols + 1] = { title = row.twin and "You wear, goes out" or "You wear", item = best and best.both and ns.Merge(char.worn[16], char.worn[17]) or row.wear, worn = true } end
	if row.key == "2h" and char.worn[17] then foot[#foot + 1] = { "Counted against both of your weapons together.", 1, 0.82, 0.2 } end
	-- First of all what has to be learned, for every thing in the window that is not worn.
	local at, seen = 1, {}
	for _, col in ipairs(cols) do
		for _, x in ipairs(not col.worn and { col.item or {}, col.item and col.item.second or nil } or {}) do
			local line = ns.LearnLine(char, x)
			if line and not seen[x.id] then seen[x.id] = true table.insert(foot, at, { line, 1, 0.6, 0.3 }) at = at + 1 end
		end
	end
	ns.SetNotes(char, c.item, row.wear, foot)
	if c.away then foot[#foot + 1] = { "Not at the auction house at the last price update.", 1, 0.5, 0.3 } end
	if at == row.at and row.dear then foot[#foot + 1] = { "Dearer than your Economy limit.", 1, 0.5, 0.3 } end
	if at == row.at then
		local better = ns.Better(row, 3)
		if #better > 0 then
			foot[#foot + 1] = { "Better ones, and why not them:", 1, 0.82, 0.12 }
			for _, b in ipairs(better) do foot[#foot + 1] = { ("%s   |cffff9a4d%s|r"):format(b.item.name, b.why), 0.95, 0.93, 0.88 } end
		end
		foot[#foot + 1] = { (#row.list > 1 and ("Click: show all %d and compare them."):format(#row.list) or "Click: find it at the auction house.") .. "", 0.5, 0.9, 0.5 }
	else foot[#foot + 1] = { "Click: put this one on the list.", 0.5, 0.9, 0.5 } end
	ns.Versus(frame, cols, heads, foot)
end

local function Tooltip(self)
	local row = self:GetParent().row or self.row
	if not row then return end
	if row.kind == "gear" and row.list then Beside(self, row, row.at) return end
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	if row.kind == "enchant" then
		GameTooltip:SetText(row.name, 1, 0.82, 0.12)
		if row.skill > 0 then GameTooltip:AddLine("The enchanter needs skill " .. row.skill .. ".", 0.95, 0.95, 0.95, true) end
		GameTooltip:AddLine("Buy the materials below and have it made. The line is ticked off when the item you wear has an enchant.", 0.8, 0.8, 0.75, true)
	else
		GameTooltip:SetHyperlink("item:" .. row.id)
	end
	if row.away then GameTooltip:AddLine("Not at the auction house at the last price update.", 1, 0.5, 0.3, true) end
	if row.dear then GameTooltip:AddLine("Dearer than your Economy limit.", 1, 0.5, 0.3, true) end
	if row.coming > 0 then GameTooltip:AddLine(("Bought, still in the mail: %d"):format(row.coming), 1, 0.82, 0.2, true) end
	GameTooltip:AddLine("Click: find it at the auction house", 0.5, 0.9, 0.5)
	GameTooltip:Show()
end

local function MakeRow()
	local f = CreateFrame("Button", nil, list.page)
	f:SetSize(INNER, 40)
	f:RegisterForClicks("LeftButtonUp")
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
	f.less = ns.Button(f, "-", 22, function() ns.Want(f.row, IsShiftKeyDown() and -5 or -1) end, 14, 22)
	f.less:SetPoint("CENTER", f, "RIGHT", -249, 0)
	f.more = ns.Button(f, "+", 22, function() ns.Want(f.row, IsShiftKeyDown() and 5 or 1) end, 14, 22)
	f.more:SetPoint("CENTER", f, "RIGHT", -161, 0)
	local function unfold() unfolded[f.row.key] = not unfolded[f.row.key] or nil ns.Refresh() end
	f.fold = ns.Button(f, "", 84, unfold, 12, 24)
	f.fold:SetPoint("CENTER", f, "RIGHT", -205, 0)
	ns.Tip(f.fold, "All of them", "Unfolds the others below, each against what you wear. Click one to put it on the list instead.")
	f.price = Text(f, 13)
	f.price:SetPoint("RIGHT", -66, 0)
	f.price:SetJustifyH("RIGHT")
	f.find = ns.Button(f, "Find", 48, function() ns.Find(f.row) end, 12, 24)
	f.find:SetPoint("RIGHT", -6, 0)
	f:SetScript("OnEnter", function(self) f.glow:Show() Tooltip(self) end)
	f:SetScript("OnLeave", function() hover = nil f.glow:Hide() GameTooltip:Hide() ns.HideVersus() end)
	f:SetScript("OnClick", function()
		if IsModifiedClick("CHATLINK") and f.row.id then
			local link = select(2, C_Item.GetItemInfo(f.row.id))
			if link then HandleModifiedItemClick(link) end
		elseif f.row.list and #f.row.list > 1 then unfold() -- as on the page with the best gear; Find has its own button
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
	f.less:SetShown(row.kind == "supply" or row.kind == "soon")
	f.fold:SetShown(gear and row.of > 1)
	f.fold.Set(unfolded[row.key] or false)
	f.more:SetShown(f.less:IsShown())
	if gear then
		f.count:SetText("")
		f.fold.text:SetText(("%d of %d  %s"):format(row.at, row.of, unfolded[row.key] and "-" or "+"))
	elseif enchant then
		f.count:SetText("")
	else
		local got = math.min(row.have + row.coming, 999)
		f.count:SetText(("%s%d|r / %d"):format(got >= row.need and "|cff7fe07f" or got > 0 and "|cffffd100" or "|cffff7a5c", got, row.need))
	end
	if row.ready then
		f.price:SetText(row.weak and row.have > 0 and "|cffb8b2a4in bags|r" or row.kind == "gear" and row.have > 0 and "|cff7fe07fin bags: wear it|r" or row.kind == "enchant" and row.have == 0 and "|cff7fe07fready to enchant|r"
			or row.have < row.need and "|cffffd100in the mail|r" or "|cff7fe07fdone|r")
	elseif enchant then
		f.price:SetText(row.cost and ns.Money(row.cost) or row.skip and "" or "|cff8c887fno price|r")
	elseif row.price then
		f.price:SetText((row.away and "|cffff9a5c~|r" or "") .. ns.Money(row.price * math.max(1, row.missing)))
	else
		f.price:SetText(row.away and "|cffff9a5cnot for sale|r" or "|cff8c887fno price|r")
	end
	f.find:SetShown(not row.ready)
	f.price:ClearAllPoints()
	f.price:SetPoint("RIGHT", row.ready and -10 or -66, 0)
	f:Show()
	return mat and 32 or 41
end

-- One of the others below a line: how it does against yours, what it costs.
local function MakeOther()
	local f = CreateFrame("Button", nil, list.page)
	f:SetSize(INNER - 34, 34)
	f:RegisterForClicks("LeftButtonUp")
	f.back = Fill(f, "BACKGROUND", 1, 1, 1, 0.045)
	f.back:SetPoint("TOPLEFT", 0, -1)
	f.back:SetPoint("BOTTOMRIGHT", 0, 1)
	f.glow = Fill(f, "BACKGROUND", 1, 0.82, 0.12, 0.1, 1)
	f.glow:SetAllPoints(f.back)
	f.glow:Hide()
	f.on = Fill(f, "ARTWORK", 1, 0.82, 0.12, 1)
	f.on:SetPoint("TOPLEFT", 0, -1)
	f.on:SetPoint("BOTTOMLEFT", 0, 1)
	f.on:SetWidth(3)
	f.num = Text(f, 12, nil, 0.72, 0.7, 0.64)
	f.num:SetPoint("LEFT", 10, 0)
	f.icon = ns.Icon(f, 26)
	f.icon:SetPoint("LEFT", 28, 0)
	f.name = Text(f, 13)
	f.name:SetPoint("LEFT", 62, 0)
	f.name:SetWidth(290)
	f.name:SetWordWrap(false)
	f.gain = Text(f, 13)
	f.gain:SetPoint("RIGHT", -206, 0)
	f.gain:SetJustifyH("RIGHT")
	f.pick = Text(f, 12, nil, 0.72, 0.7, 0.64)
	f.pick:SetPoint("LEFT", f, "RIGHT", -196, 0)
	f.price = Text(f, 13)
	f.find = ns.Button(f, "Find", 44, function()
		local item = f.row.list[f.at].item
		ns.Find({ id = item.id, name = item.name, key = f.row.key })
	end, 12, 22)
	f.find:SetPoint("RIGHT", -4, 0)
	f.price:SetPoint("RIGHT", -56, 0)
	f.price:SetJustifyH("RIGHT")
	f:SetScript("OnEnter", function() f.glow:Show() Beside(f, f.row, f.at) end)
	f:SetScript("OnLeave", function() hover = nil f.glow:Hide() ns.HideVersus() end)
	f:SetScript("OnClick", function() ns.HideVersus() ns.Choose(f.row, f.at) end)
	return f
end

local function FillOther(f, row, at, y)
	local c = row.list[at]
	local item, chosen = c.item, at == row.at
	f.row, f.at = row, at
	f:ClearAllPoints()
	f:SetPoint("TOPLEFT", 34, -y)
	f.on:SetShown(chosen)
	f.num:SetText(tostring(at))
	f.icon.tex:SetTexture(item.icon)
	local q = ns.QUALITY[item.q] or ns.QUALITY[1]
	f.icon.color(q, 0.9)
	f.name:SetText(item.name .. (item.stats.dps and ("  |cffb8b2a4%.1f dps, %.1f|r"):format(item.stats.dps, item.speed) or ""))
	f.name:SetTextColor(q[1], q[2], q[3])
	f.gain:SetText(c.percent and ns.Percent(c.percent, true) or row.now > 0 and ns.Percent((c.score / row.now - 1) * 100) or next(ns.Who().worn) and "|cff7fe07fempty slot|r" or ns.Percent((c.score / math.max(0.01, row.list[1].score) - 1) * 100))
	f.pick:SetText(ns.ToLearn(ns.Who(), item) and "|cffff9a5clearn first|r" or chosen and "|cffffd100chosen|r" or "")
	f.price:SetText(c.own and "|cff7fe07fin bags|r" or c.away and "|cffff9a5cnot for sale|r" or c.price and ns.Money(c.price) or "|cff8c887fno price|r")
	f:Show()
	return 35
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
	h.copy = ns.Button(h, "Search in TSM", 104, function() ns.CopyAll(h.key) end, 12, 22)
	h.copy:SetPoint("RIGHT", -2, 1)
	h.all = ns.Button(h, "Compare all", 100, ns.OpenWeapons, 12, 22)
	ns.Tip(h.all, "Compare all", "Every weapon of this level against yours, with and without an enchant.")
	ns.Tip(h.copy, "Search in TSM", "Only this part. With TSM's Shopping page open it goes straight into its search. Otherwise you get one text to paste there.")
	return h
end

-- A small window over the page with what has to be known before buying: two weapons come later, a kind of weapon has to be learned.
-- Each once on a page for a character and build, until the next login.
local told, notice = {}, nil
local function Notes(char, page, items)
	local out, start = {}, (char.key or char.name or "") .. ns.Build(char).id .. page
	local from = ns.DualFrom(char)
	if from then
		out[1] = { mark = start, title = ("Dwie bronie dopiero od %d poziomu"):format(from), go = ("Pokaż %d poziom"):format(from), from = from,
			text = ("%s ma %d poziom i nie może jeszcze nosić dwóch broni naraz. Dlatego na razie polecam broń dwuręczną. Na %d poziomie nauczy tego trener klasy."):format(char.name or "Ta postać", ns.Level(char), from) }
	end
	local names, kinds, mark, master = {}, {}, "", nil
	for _, x in ipairs(items or {}) do
		local learn, where, polish = ns.ToLearn(char, x)
		if learn then
			names[#names + 1] = x.name
			master = master or ns.Masters(x.sub, ns.Side(char))[1]
			if not kinds[learn] then
				kinds[learn] = true
				kinds[#kinds + 1] = ("%s (%s)%s"):format(polish or learn, learn, where and ", uczy weapon master: " .. where:gsub(" or ", " albo ") or "")
				mark = mark .. learn
			end
		end
	end
	if #names > 0 then
		out[#out + 1] = { mark = start .. mark, title = "Najpierw naucz się tej broni", master = master, go = master and (ns.HasArrow() and "Prowadź: " .. master[2] or "Kopiuj /way"),
			text = ("%s: dobry wybór, ale %s jeszcze tego nie założy. Zanim kupisz, naucz się:\n%s."):format(table.concat(names, " i "), char.name or "ta postać", table.concat(kinds, "\n")) }
	end
	return out
end

function ns.Notice(char, page, items)
	if notice then notice:Hide() end
	local now
	for _, n in ipairs(Notes(char, page, items)) do if not told[n.mark] then now = n break end end
	if not now then return end
	if not notice then
		local f = CreateFrame("Frame", nil, win)
		f:SetPoint("CENTER", 0, 40)
		f:SetFrameStrata("DIALOG")
		f:EnableMouse(true)
		ns.Dress(f, 0.5, nil, ns.Look())
		f.title = ns.PolishText(f, 18, "", 1, 0.82, 0.12)
		f.title:SetPoint("TOP", 0, -24)
		f.text = ns.PolishText(f, 14, "", 0.95, 0.93, 0.88)
		f.text:SetPoint("TOP", 0, -56)
		f.text:SetWidth(390)
		f.text:SetJustifyH("CENTER")
		f.ok = ns.Button(f, "OK", 110, function()
			told[f.note.mark] = true
			ns.Notice(f.char, f.page, f.items) -- the next one, if there is more to say
		end, 14, 30)
		f.go = ns.Button(f, "", 200, function()
			told[f.note.mark] = true
			f:Hide()
			if f.note.master then ns.Waypoint(f.note.master) ns.Notice(f.char, f.page, f.items) return end
			local who = f.char
			ns.ahead, ns.forDual = f.note.from - who.level, true
			who.style, who.pick = "dual", {}
			ns.Changed()
			ns.Open(f.page)
		end, 14, 30)
		ns.Polish(f.go.text, 14)
		f.go:SetPoint("BOTTOMRIGHT", -60, 22)
		notice = f
	end
	notice.note, notice.char, notice.page, notice.items = now, char, page, items
	notice.title:SetText(now.title)
	notice.text:SetText(now.text)
	notice:SetSize(450, ns.Tall(notice.text, 14) + 126)
	notice.go:SetShown(now.go ~= nil)
	if now.go then notice.go.text:SetText(now.go) end
	notice.ok:ClearAllPoints()
	if now.go then notice.ok:SetPoint("BOTTOMLEFT", 60, 22) else notice.ok:SetPoint("BOTTOM", 0, 22) end
	notice:Show()
end

---------------------------------------------------------------
-- Drawing it all
---------------------------------------------------------------
local function Draw()
	local char = ns.Who()
	local plan = ns.GetPlan(char)
	if tab == "shop" then
		local arms = {}
		for _, row in ipairs(plan.rows) do if row.section == "weapon" and row.missing > 0 then arms[#arms + 1] = row.item end end
		ns.Notice(char, "shop", arms)
	end
	local shown = ns.Shown(plan)
	local level, mode, build = ns.Level(char), ns.Mode(char), ns.Build(char)
	win.who.text:SetText(ns.ClassColor(char.class, char.name))
	win.race.Tell(char)
	win.build.text:SetText(ns.BuildName(char))
	win.level.Tell(char)
	win.eco.Set(mode == "eco")
	win.max.Set(mode == "max")
	win.left.Set(ns.db.left or false)

	local n, used, y, more = 0, 0, 0, 0
	win.where = {}
	for _, s in ipairs(ns.SECTIONS) do
		local by = plan.by[s[1]]
		if by and by.rows > 0 then
			used = used + 1
			local h = heads[used] or MakeHead()
			heads[used] = h
			h.key = s[1]
			win.where[s[1]] = y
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
			h.all:SetShown(s[1] == "weapon")
			h.all:ClearAllPoints()
			h.all:SetPoint("RIGHT", buy and -112 or -2, 1)
			h.state:SetPoint("RIGHT", (buy and -116 or -8) - (s[1] == "weapon" and 106 or 0), 0)
			h:Show()
			y = y + 32
			for _, row in ipairs(shown) do
				if row.section == s[1] then
					n = n + 1
					rows[n] = rows[n] or MakeRow()
					y = y + FillRow(rows[n], row, y)
					if row.list and #row.list > 1 and unfolded[row.key] then
						for i = 1, #row.list do
							more = more + 1
							others[more] = others[more] or MakeOther()
							y = y + FillOther(others[more], row, i, y)
						end
						y = y + 6
					end
				end
			end
			y = y + 10
		end
	end
	for i = n + 1, #rows do rows[i]:Hide() end
	for i = more + 1, #others do others[i]:Hide() end
	-- The list moved under the mouse: tell about what is there now.
	local h = hover
	if h and h:IsVisible() and h.row and h.row.list then Beside(h, h.row, h.at or h.row.at) else hover = nil ns.HideVersus() end
	for i = used + 1, #heads do heads[i]:Hide() end
	list.Fit(y)
	win.every.text:SetText(ns.Wanted() > 0 and "Untick all" or "Tick all")
	local there, wide = 0, math.floor((INNER - 88 - 6 * used) / math.max(1, used))
	for i, s in ipairs(ns.SECTIONS) do
		local b = win.jumps[i]
		b:SetShown(win.where[s[1]] ~= nil)
		if win.where[s[1]] then
			b:SetWidth(wide)
			b:SetPoint("TOPLEFT", 36 + 94 + there * (wide + 6), -167)
			there = there + 1
		end
	end
	ns.ShowPart()

	local part = plan.all > 0 and plan.ready / plan.all or 0
	win.bar:SetWidth(math.max(1, (INNER - 2) * part))
	win.bar:SetColorTexture(0.9 - 0.62 * part, 0.42 + 0.3 * part, 0.16, 0.9)
	win.done:SetText(plan.all > 0 and ("%d of %d ready"):format(plan.ready, plan.all) or "Nothing ticked")
	local gold = ns.Me().gold or 0
	win.cost:SetText(("Left to buy: %s%s     You have: %s"):format(ns.Money(plan.cost), plan.unknown > 0 and (" + %d without a price"):format(plan.unknown) or "",
		(gold < plan.cost and "|cffff7a5c" or "") .. ns.Money(gold)))
	ns.ShowPrices()
end

-- Lights the button of the part that is on the screen.
function ns.ShowPart()
	if not win or not win.where then return end
	local at, now = list.bar:GetValue() + 20
	local last = list.more or 0
	for _, s in ipairs(ns.SECTIONS) do if win.where[s[1]] and (win.where[s[1]] <= at or win.aim == s[1] and at - 20 >= last) then now = s[1] end end
	for i, s in ipairs(ns.SECTIONS) do if win.jumps[i].on ~= (s[1] == now) then win.jumps[i].Set(s[1] == now) end end
end

-- How old the prices are, and the blue line while they are being asked for.
function ns.ShowPrices()
	if not win or not win.tsm then return end
	win.fresh:SetShown(ns.HasTSM())
	local busy, waiting = ns.asking, ns.WaitingForTSM()
	win.asking:SetShown(ns.HasTSM() and (busy or waiting) and true or false)
	if not ns.HasTSM() then
		win.tsm:SetText("|cffff9a5cTSM is not loaded: no prices|r")
	elseif not busy and not waiting and not ns.HasPrices() and not ns.WaitingForTSM() then
		win.tsm:SetText("|cffff9a5cNo prices. Restart the\nTSM app, then Refresh.|r")
	elseif busy or waiting then
		win.asked:SetWidth(math.max(2, 130 * (busy or (GetTime() * 0.6) % 1)))
		win.tsm:SetText(busy and "|cff73b8ffRefreshing the prices...|r" or "|cff73b8ffWaiting for TSM...|r")
	else
		local done = ns.refreshed
		local first = done and GetTime() - done[1] < 5 and (done[2] > 0 and ("|cff7fe07f%d prices changed|r"):format(done[2]) or "|cff7fe07fChecked, no change|r")
		local time, age = ns.priceTime
		if time then
			local m = math.max(0, math.floor(((GetServerTime and GetServerTime() or time) - time) / 60))
			age = m < 60 and ("%d min ago"):format(m) or ("%d h %d min ago"):format(math.floor(m / 60), m % 60)
			if m >= 120 then age = "|cffff9a5c" .. age .. "|r" end
		end
		local from = time and "Prices from " .. date("%H:%M", time) or "Prices from TSM"
		win.tsm:SetText(first and first .. "\n" .. from or from .. (age and "\n" .. age or ""))
	end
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
			-- Two weapons before the class learns it: the page goes to the level at which it does.
			local from = h == "dual" and ns.CLASSES[char.class].dual or 0
			local early = from > char.level
			if early then word = ("two weapons, from level %d"):format(from) end
			out[#out + 1] = { #b.hands > 1 and ("%s, %s"):format(b.name, word) or b.name, function()
				if early then ns.ahead, ns.forDual = from - char.level, true elseif ns.forDual then ns.ahead, ns.forDual = 0, nil end
				char.build, char.style, char.pick = b.id, h, {} ns.Changed() ns.RefreshRotation() end,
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
		GameTooltip:AddLine("Click to change the build.", 0.5, 0.9, 0.5, true)
		GameTooltip:Show()
	end)
	frame:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

local TABS = { { "guide", "Guide" }, { "talents", "Talents" }, { "rotation", "Rotation" }, { "bars", "Bars" }, { "gear", "Best gear" }, { "shop", "Shopping" }, { "options", "Options" } }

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

	win:HookScript("OnHide", function() ns.HideVersus() end)
	win.tabs = {}
	for i, t in ipairs(TABS) do
		local b = ns.Button(win, t[2], 80, function() ns.Open(t[1]) end, 13, 30)
		b:SetPoint("TOPRIGHT", -44 - (#TABS - i) * 83, -36)
		win.tabs[t[1]] = b
	end

	-- Shopping
	local shop = CreateFrame("Frame", nil, win)
	shop:SetAllPoints()
	win.shop = shop
	win.who = ns.Button(shop, "", 104, function(b) ns.Drop(b, Characters()) end)
	win.who:SetPoint("TOPLEFT", 36, -80)
	ns.Tip(win.who, "Whose list", "Shop on your main one for any other character. Each has its own list once you logged in on it. Below them is every class, also one you do not play yet: set its level with < and >.")
	win.race = ns.RaceButton(shop, win.who)
	win.build = ns.Button(shop, "", 130, function(b) ns.Drop(b, Builds()) end)
	win.build:SetPoint("LEFT", win.race, "RIGHT", 6, 0)
	ns.WhyTip(win.build)
	local down = ns.Button(shop, "<", 24, function() ns.Step(-1) end)
	down:SetPoint("LEFT", win.build, "RIGHT", 12, 0)
	win.level = ns.LevelButton(shop)
	win.level:SetPoint("LEFT", down, "RIGHT", 4, 0)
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

	-- Straight to a part of the list, and all the ticks at once.
	win.every = ns.Button(shop, "", 88, function() ns.ToggleAll(ns.Wanted() == 0) end, 12, 24)
	win.every:SetPoint("TOPLEFT", 36, -167)
	ns.Tip(win.every, "All the ticks", "Unticks everything on the list, so that you can tick only what you want. When nothing is ticked it ticks everything.")
	win.jumps = {}
	for i, s in ipairs(ns.SECTIONS) do
		local b = ns.Button(shop, ({ supply = "Potions, food", armor = "Gear", soon = "Coming soon" })[s[1]] or s[2], 112, function()
			local hide = ns.Who().hide
			if hide["#" .. s[1]] then hide["#" .. s[1]] = nil ns.Changed() end
			win.aim = s[1]
			list.bar:SetValue(win.where[s[1]] or 0)
			ns.ShowPart()
		end, 12, 24)
		win.jumps[i] = b
	end

	list = ns.Scroll(shop, INNER)
	list:SetPoint("TOPLEFT", 36, -198)
	list:SetPoint("BOTTOMRIGHT", win, "BOTTOMRIGHT", -W + 36 + INNER, 68)

	local next = ns.Button(shop, "Find next", 140, ns.FindNext, 14, 30)
	next:SetPoint("BOTTOMLEFT", 36, 28)
	ns.Tip(next, "Find next", "Goes to the next missing thing on the list and searches for it at the auction house.")
	local all = ns.Button(shop, "Search all in TSM", 160, function() ns.CopyAll() end, 14, 30)
	all:SetPoint("LEFT", next, "RIGHT", 8, 0)
	ns.Tip(all, "Search all in TSM", "With TSM's Shopping page open it goes straight into its search. Otherwise you get one text to paste there.")
	local fresh = ns.Button(shop, "Refresh", 74, function() if IsShiftKeyDown() or not ns.HasPrices() and not ns.WaitingForTSM() then (C_UI and C_UI.Reload or ReloadUI)() else ns.RefreshPrices() end end, 12, 30)
	fresh:SetPoint("LEFT", all, "RIGHT", 8, 0)
	ns.Tip(fresh, "Refresh the prices", "Asks TSM for every price again. It also happens by itself once a minute while this list is open.",
		"TSM reads new prices from its Windows program only when the game loads. Shift+click reloads the game's windows and brings the newest.")
	win.fresh = fresh
	win.tsm = Text(shop, 11)
	win.tsm:SetPoint("TOPLEFT", fresh, "TOPRIGHT", 9, -1)
	win.tsm:SetWidth(134)
	win.asking = CreateFrame("Frame", nil, shop)
	win.asking:SetSize(130, 4)
	win.asking:SetPoint("BOTTOMLEFT", fresh, "BOTTOMRIGHT", 9, 0)
	Fill(win.asking, "BACKGROUND", 0, 0, 0, 0.6):SetAllPoints()
	win.asked = Fill(win.asking, "ARTWORK", 0.45, 0.72, 1, 0.95)
	win.asked:SetPoint("TOPLEFT")
	win.asked:SetPoint("BOTTOMLEFT")
	win.asked:SetWidth(1)
	local passed = 0
	shop:SetScript("OnUpdate", function(_, t)
		passed = passed + t
		if passed > 0.5 then passed = 0 ns.KeepPrices() ns.ShowPrices() end
		ns.ShowPart()
	end)
	shop:SetScript("OnShow", function() ns.KeepPrices() ns.ShowPrices() end)

	-- The other pages are made by their own files.
	for _, key in ipairs({ "guide", "talents", "rotation", "bars", "gear", "options" }) do
		local f = CreateFrame("Frame", nil, win)
		f:SetAllPoints()
		f:Hide()
		win[key] = f
	end
	ns.MakeGuide(win.guide, INNER)
	ns.MakeTalents(win.talents, INNER)
	ns.MakeRotation(win.rotation, INNER)
	ns.MakeBars(win.bars, INNER)
	ns.MakeGear(win.gear, INNER)
	ns.MakeOptions(win.options, INNER)
end

function ns.Refresh()
	if ns.DrawWeapons then ns.DrawWeapons() end
	if not win or not win:IsShown() then return end
	if tab == "shop" then Draw() elseif tab == "rotation" then ns.DrawRotation() elseif tab == "guide" then ns.DrawGuide() elseif tab == "talents" then ns.DrawTalents()
	elseif tab == "bars" then ns.DrawBars() elseif tab == "gear" then ns.DrawGear() else ns.DrawOptions() end
end

function ns.Open(which)
	if not ns.Me() then return end
	if not win then Create() end
	tab = which or tab or "guide"
	ns.HideVersus()
	if notice and notice.page ~= tab then notice:Hide() end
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
	if msg == "bags" then ns.OpenBags() return end
	ns.Toggle(({ guide = 1, talents = 1, rotation = 1, bars = 1, gear = 1, options = 1, shop = 1 })[msg or ""] and msg or nil)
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
