-- The big BukLasu menu: draws what MenuPages.lua lists. Opens from the button at the map or with /buk.
local ADDON, ns = ...

local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\media\\"
local ELLES = "Interface\\AddOns\\BukLasuEllesmere\\media\\"
local FONT = "Fonts\\FRIZQT__.TTF" -- its own, so the text settings cannot break the menu they are changed in
local WIDTH, HEIGHT, SIDE = 1080, 700, 206
local LEFT, INNER = SIDE + 34, 814 -- where the page starts, and its width
local VIEW, VIEWY = 206, 108       -- the preview
local menu, page, art
local pages, painted, made = {}, {}, 0

---------------------------------------------------------------
-- Small parts
---------------------------------------------------------------
local BRONZE = { 0.66, 0.47, 0.26 }
local function Accent() return ns.ACCENT[ns.MenuDB().accent] or ns.ACCENT.gold end
local function MetalColor() return ns.METAL[ns.MenuDB().metal] or BRONZE end
-- fn(accent, metal) runs now and after every change of the menu's colors.
local function Paint(fn) painted[#painted + 1] = fn fn(Accent(), MetalColor()) end

function ns.Text(parent, size, text, r, g, b)
	local f = parent:CreateFontString(nil, "OVERLAY")
	f:SetFont(FONT, size, "")
	f:SetShadowColor(0, 0, 0, 1)
	f:SetShadowOffset(1, -1)
	f:SetTextColor(r or 0.93, g or 0.91, b or 0.86)
	f:SetJustifyH("LEFT")
	f:SetText(text or "")
	return f
end
local Text = ns.Text

function ns.Fill(parent, layer, r, g, b, a, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub or 0)
	t:SetColorTexture(r, g, b, a)
	return t
end
local Fill = ns.Fill

function ns.Picture(parent, layer, file, sub)
	local t = parent:CreateTexture(nil, layer, nil, sub or 0)
	t:SetTexture(file, nil, nil, "TRILINEAR")
	return t
end
local Picture = ns.Picture

-- A thin frame of four lines; returns a function that colors it.
function ns.Border(parent, width)
	local l = {}
	for i = 1, 4 do l[i] = Fill(parent, "BORDER", 1, 1, 1, 1, 2) end
	l[1]:SetPoint("TOPLEFT") l[1]:SetPoint("TOPRIGHT") l[1]:SetHeight(width or 1)
	l[2]:SetPoint("BOTTOMLEFT") l[2]:SetPoint("BOTTOMRIGHT") l[2]:SetHeight(width or 1)
	l[3]:SetPoint("TOPLEFT") l[3]:SetPoint("BOTTOMLEFT") l[3]:SetWidth(width or 1)
	l[4]:SetPoint("TOPRIGHT") l[4]:SetPoint("BOTTOMRIGHT") l[4]:SetWidth(width or 1)
	return function(c, a) for i = 1, 4 do l[i]:SetColorTexture(c[1], c[2], c[3], a) end end
end
local Border = ns.Border

function ns.Icon(parent, index, size)
	local t = Picture(parent, "ARTWORK", MEDIA .. "menuicons")
	local x, y = (index - 1) % 8, math.floor((index - 1) / 8)
	t:SetTexCoord(x / 8, (x + 1) / 8, y / 2, (y + 1) / 2)
	t:SetSize(size, size)
	return t
end

local Icon = ns.Icon

local function Num(v) return ("%d"):format(math.floor(v + 0.5)) end

-- Named, because the gamepad presses buttons by their name.
local function Clicky(parent, w, h, run)
	made = made + 1
	local b = CreateFrame("Button", "BukLasuMenuButton" .. made, parent)
	b:SetSize(w, h)
	b:RegisterForClicks("LeftButtonUp")
	b:SetScript("OnClick", run)
	return b
end

function ns.Button(parent, text, w, run, size)
	local b = Clicky(parent, w, 26, run)
	Fill(b, "BACKGROUND", 0.05, 0.045, 0.04, 0.85):SetAllPoints()
	local glow = Fill(b, "BACKGROUND", 1, 1, 1, 0.12, 1)
	glow:SetPoint("TOPLEFT", 1, -1)
	glow:SetPoint("BOTTOMRIGHT", -1, 1)
	glow:Hide()
	local color = Border(b)
	b.text = Text(b, size or 13, text)
	b.text:SetPoint("CENTER")
	Paint(function(a, m)
		color(m, 0.9)
		glow:SetColorTexture(a[1], a[2], a[3], 0.16)
		b.text:SetTextColor(a[1], a[2], a[3])
	end)
	b:SetScript("OnEnter", function() glow:Show() end)
	b:SetScript("OnLeave", function() glow:Hide() end)
	return b
end

local Button = ns.Button

---------------------------------------------------------------
-- The list that drops down from a choice
---------------------------------------------------------------
local drop
local function Swatch(row, key)
	local list = row.key == "metal" and ns.METAL or row.key == "stone" and ns.STONE or (row.key == "accent" or row.key == "edgeColor") and ns.ACCENT
	if row.key == "tint" or row.key == "paint" then return ns.TINT[key] end
	if not list then return end
	return list[key] or BRONZE
end

local function OpenDrop(from, row)
	if not drop then
		drop = CreateFrame("Button", "BukLasuMenuDrop", menu)
		drop:SetAllPoints(UIParent)
		drop:SetFrameLevel(menu:GetFrameLevel() + 200)
		drop:SetScript("OnClick", function() drop:Hide() end)
		drop:SetScript("OnHide", function() menu.PadAgain() end)
		drop.box = CreateFrame("Frame", nil, drop)
		drop.box:SetFrameLevel(drop:GetFrameLevel() + 2)
		drop.box:EnableMouse(true)
		Fill(drop.box, "BACKGROUND", 0.035, 0.032, 0.03, 0.98):SetAllPoints()
		drop.color = Border(drop.box)
		drop.lines = {}
	end
	local accent = Accent()
	drop.color(MetalColor(), 1)
	local now = ns.Get(row)
	for i, item in ipairs(row.list) do
		local l = drop.lines[i]
		if not l then
			l = Clicky(drop.box, 10, 24, nil)
			l:SetFrameLevel(drop.box:GetFrameLevel() + 1)
			l.back = Fill(l, "BACKGROUND", 1, 1, 1, 0.1)
			l.back:SetAllPoints()
			l.dot = Picture(l, "ARTWORK", MEDIA .. "round")
			l.dot:SetSize(12, 12)
			l.dot:SetPoint("LEFT", 9, 0)
			l.text = Text(l, 13)
			l:SetPoint("TOPLEFT", 2, -3 - (i - 1) * 24)
			l:SetPoint("RIGHT", -2, 0)
			l:SetScript("OnEnter", function() l.back:Show() end)
			l:SetScript("OnLeave", function() l.back:SetShown(l.on) end)
			drop.lines[i] = l
		end
		local color = Swatch(row, item[1])
		l.on = item[1] == now
		l.back:SetColorTexture(accent[1], accent[2], accent[3], 0.2)
		l.back:SetShown(l.on)
		l.dot:SetShown(color ~= nil)
		if color then l.dot:SetVertexColor(color[1], color[2], color[3]) end
		l.text:ClearAllPoints()
		l.text:SetPoint("LEFT", color and 28 or 10, 0)
		l.text:SetText(item[2])
		if l.on then l.text:SetTextColor(accent[1], accent[2], accent[3]) else l.text:SetTextColor(0.93, 0.91, 0.86) end
		l:SetScript("OnClick", function() drop:Hide() ns.Set(row, item[1]) end)
		l:Show()
	end
	for i = #row.list + 1, #drop.lines do drop.lines[i]:Hide() end
	local tall = #row.list * 24 + 6
	drop.box:SetSize(math.max(from:GetWidth(), 178), tall)
	drop.box:ClearAllPoints()
	-- Upwards when there is no room below.
	local room = (from:GetBottom() or 0) - (menu:GetBottom() or 0)
	if room > tall + 8 then drop.box:SetPoint("TOPLEFT", from, "BOTTOMLEFT", 0, -2)
	elseif (menu:GetTop() or 0) - (from:GetTop() or 0) > tall + 8 then drop.box:SetPoint("BOTTOMLEFT", from, "TOPLEFT", 0, 2)
	else drop.box:SetPoint("BOTTOMRIGHT", from, "BOTTOMLEFT", -30, 6 - room) end
	drop:Show()
	menu.PadAgain()
end

---------------------------------------------------------------
-- The controls. Each gives the row a Refresh and its buttons for the gamepad.
---------------------------------------------------------------
local MAKE = {}

function MAKE.toggle(f, row)
	local b = Clicky(f, 46, 24, function() ns.Set(row, not ns.Get(row)) end)
	b:SetPoint("RIGHT", -14, 0)
	local parts = {}
	for i = 1, 3 do
		parts[i] = i == 3 and Fill(b, "ARTWORK", 1, 1, 1, 1) or Picture(b, "ARTWORK", MEDIA .. "round")
		parts[i]:SetSize(22, 22)
		parts[i]:SetPoint(i == 1 and "LEFT" or i == 2 and "RIGHT" or "CENTER")
	end
	local knob = Picture(b, "OVERLAY", MEDIA .. "round", 1)
	knob:SetSize(16, 16)
	f.Refresh = function()
		local on, a = ns.Get(row), Accent()
		local r, g, bl = 0.2, 0.19, 0.18
		if on then r, g, bl = a[1] * 0.8, a[2] * 0.8, a[3] * 0.8 end
		parts[1]:SetVertexColor(r, g, bl)
		parts[2]:SetVertexColor(r, g, bl)
		parts[3]:SetColorTexture(r, g, bl, 1)
		knob:ClearAllPoints()
		knob:SetPoint(on and "RIGHT" or "LEFT", on and -3 or 3, 0)
		if on then knob:SetVertexColor(0.08, 0.06, 0.04) else knob:SetVertexColor(0.6, 0.58, 0.55) end
	end
	f:EnableMouse(true)
	f:SetScript("OnMouseUp", function() ns.Set(row, not ns.Get(row)) end) -- the whole row is the switch
	return 60, { b }
end

function MAKE.slider(f, row)
	local box = CreateFrame("EditBox", nil, f)
	box:SetSize(54, 24)
	box:SetPoint("RIGHT", -12, 0)
	box:SetFont(FONT, 13, "")
	box:SetJustifyH("CENTER")
	box:SetAutoFocus(false)
	Fill(box, "BACKGROUND", 0.03, 0.028, 0.025, 0.9):SetAllPoints()
	local edge = Border(box)
	local function step(by) return function() ns.Set(row, ns.Get(row) + by * row.step) end end
	local more = Clicky(f, 18, 24, step(1))
	more:SetPoint("RIGHT", box, "LEFT", -4, 0)
	local s = CreateFrame("Slider", nil, f)
	s:SetOrientation("HORIZONTAL")
	s:SetSize(104, 22)
	s:SetPoint("RIGHT", more, "LEFT", -6, 0)
	s:SetMinMaxValues(row.min, row.max)
	s:SetValueStep(row.step)
	s:SetObeyStepOnDrag(true)
	local less = Clicky(f, 18, 24, step(-1))
	less:SetPoint("RIGHT", s, "LEFT", -6, 0)
	local sign = { Text(less, 18, "-"), Text(more, 16, "+") }
	sign[1]:SetPoint("CENTER") sign[2]:SetPoint("CENTER")
	local track = Fill(s, "BACKGROUND", 0.03, 0.028, 0.025, 1)
	track:SetHeight(6) track:SetPoint("LEFT") track:SetPoint("RIGHT")
	local full = Fill(s, "BORDER", 1, 1, 1, 1)
	full:SetHeight(4) full:SetPoint("LEFT", 1, 0)
	s:SetThumbTexture(MEDIA .. "round")
	local thumb = s:GetThumbTexture()
	thumb:SetSize(16, 16)
	Paint(function(a, m)
		edge(m, 0.6)
		full:SetColorTexture(a[1] * 0.75, a[2] * 0.75, a[3] * 0.75, 1)
		thumb:SetVertexColor(a[1], a[2], a[3])
		box:SetTextColor(a[1], a[2], a[3])
		for _, t in ipairs(sign) do t:SetTextColor(m[1], m[2], m[3]) end
	end)
	local quiet
	f.Refresh = function()
		local v = ns.Get(row)
		quiet = true
		s:SetValue(v)
		quiet = false
		full:SetWidth(math.max(0.01, 102 * math.max(0, math.min(1, (v - row.min) / (row.max - row.min)))))
		if not box:HasFocus() then box:SetText(Num(v) .. row.unit) end
	end
	-- This menu's own size would run away from under the mouse: it changes when the slider is let go.
	local late = row.src == "menu" and row.key == "scale"
	s:SetScript("OnValueChanged", function(_, v)
		if quiet then return end
		if late and IsMouseButtonDown("LeftButton") then
			f.later = v
			box:SetText(Num(v) .. row.unit)
		elseif math.abs(ns.Get(row) - v) >= row.step / 2 then
			ns.Set(row, v)
		end
	end)
	s:SetScript("OnMouseUp", function()
		local v = f.later
		f.later = nil
		if v then ns.Set(row, v) end
	end)
	box:SetScript("OnEditFocusGained", function() box:SetText(Num(ns.Get(row))) box:HighlightText() end)
	box:SetScript("OnEnterPressed", function()
		local v = tonumber((box:GetText():gsub("[^%d%-%.]", "")))
		box:ClearFocus()
		if v then ns.Set(row, v) end
	end)
	box:SetScript("OnEscapePressed", function() box:ClearFocus() end)
	box:SetScript("OnEditFocusLost", function() f.Refresh() end)
	return 232, { less, more }
end

function MAKE.choice(f, row)
	local function cycle(by) return function()
		local now, at = ns.Get(row), 0
		for i, item in ipairs(row.list) do if item[1] == now then at = i end end
		if at == 0 then at = by > 0 and 0 or 1 end
		ns.Set(row, row.list[(at - 1 + by) % #row.list + 1][1])
	end end
	local nxt = Clicky(f, 20, 26, cycle(1))
	nxt:SetPoint("RIGHT", -12, 0)
	local b
	b = Clicky(f, 158, 26, function() OpenDrop(b, row) end)
	b:SetPoint("RIGHT", nxt, "LEFT", -2, 0)
	local prev = Clicky(f, 20, 26, cycle(-1))
	prev:SetPoint("RIGHT", b, "LEFT", -2, 0)
	Fill(b, "BACKGROUND", 0.03, 0.028, 0.025, 0.9):SetAllPoints()
	local edge = Border(b)
	local dot = Picture(b, "ARTWORK", MEDIA .. "round")
	dot:SetSize(12, 12)
	dot:SetPoint("LEFT", 9, 0)
	local text = Text(b, 13)
	local down, l, r = Icon(b, 15, 14), Icon(prev, 16, 14), Icon(nxt, 16, 14)
	down:SetPoint("RIGHT", -7, -1)
	l:SetPoint("CENTER") l:SetTexCoord(1, 7 / 8, 0.5, 1) -- the same arrow, mirrored
	r:SetPoint("CENTER")
	Paint(function(a, m)
		edge(m, 0.6)
		for _, t in ipairs({ down, l, r }) do t:SetVertexColor(m[1], m[2], m[3]) end
	end)
	f.Refresh = function()
		local now, name = ns.Get(row), "Mixed"
		for _, item in ipairs(row.list) do if item[1] == now then name = item[2] end end
		local color = Swatch(row, now)
		dot:SetShown(color ~= nil)
		if color then dot:SetVertexColor(color[1], color[2], color[3]) end
		text:ClearAllPoints()
		text:SetPoint("LEFT", color and 28 or 10, 0)
		text:SetPoint("RIGHT", -22, 0)
		text:SetWordWrap(false)
		text:SetText(name)
	end
	return 218, { prev, b, nxt }
end

function MAKE.button(f, row)
	local b = Button(f, row.text, 116, function() ns.RUN[row.run]() ns.MenuChanged() end)
	b:SetPoint("RIGHT", -12, 0)
	return 134, { b }
end

function MAKE.head(f, row)
	local t = Text(f, 15, row.text)
	t:SetPoint("BOTTOMLEFT", 2, 7)
	local line = Fill(f, "ARTWORK", 1, 1, 1, 1)
	line:SetHeight(1)
	line:SetPoint("LEFT", t, "RIGHT", 12, 0)
	line:SetPoint("RIGHT", 0, 0)
	Paint(function(a, m)
		t:SetTextColor(a[1], a[2], a[3])
		line:SetColorTexture(m[1], m[2], m[3], 0.45)
	end)
end

function MAKE.note(f, row)
	local t = Text(f, 12, row.text, 0.68, 0.65, 0.6)
	t:SetPoint("LEFT", 4, 0)
	t:SetPoint("RIGHT", -4, 0)
	if row.live then f.Refresh = function() t:SetText(ns[row.live]()) end end
end

-- A card that can be picked; draw puts the picture in, on(): is it the one in use.
local function Card(f, name, w, h, run, on)
	local b = Clicky(f, w, h, run)
	Fill(b, "BACKGROUND", 0.02, 0.018, 0.016, 0.6):SetAllPoints()
	local color, over = Border(b), nil
	local text = Text(b, 11, name)
	text:SetPoint("BOTTOM", 0, 6)
	text:SetWidth(w - 8)
	text:SetJustifyH("CENTER")
	text:SetWordWrap(false)
	local wash = Fill(b, "BACKGROUND", 1, 1, 1, 0.1, 1)
	wash:SetAllPoints()
	function b.Refresh()
		local a, m, picked = Accent(), MetalColor(), on()
		color((picked or over) and a or m, picked and 1 or over and 0.7 or 0.35)
		wash:SetColorTexture(a[1], a[2], a[3], 0.14)
		wash:SetShown(picked)
		if picked then text:SetTextColor(a[1], a[2], a[3]) else text:SetTextColor(0.85, 0.83, 0.78) end
	end
	b:SetScript("OnEnter", function() over = true b.Refresh() end)
	b:SetScript("OnLeave", function() over = false b.Refresh() end)
	b.text = text
	return b
end

local DRAW = {}
function DRAW.frame(b, key)
	local t = Picture(b, "ARTWORK", ELLES .. "s" .. key .. "_a.tga")
	local bar = Fill(b, "BORDER", 0.13, 0.47, 0.16, 1)
	bar:SetSize(98, 40)
	bar:SetPoint("CENTER", 0, 9)
	t:SetSize(98 * 1.294, 40 * 1.57)
	t:SetPoint("CENTER", 0, 9)
end
function DRAW.shape(b, key)
	local back = Picture(b, "BORDER", MEDIA .. "round")
	back:SetVertexColor(0.16, 0.2, 0.12)
	back:SetSize(56, 56)
	back:SetPoint("CENTER", 0, 8)
	local t = Picture(b, "ARTWORK", ELLES .. "map_f" .. key .. ".png")
	t:SetSize(84, 84)
	t:SetPoint("CENTER", 0, 8)
end
function DRAW.color(b, key)
	for i, c in ipairs(ns.MAPCOLOR[key]) do
		local t = Fill(b, "ARTWORK", c[1] / 255, c[2] / 255, c[3] / 255, 1)
		t:SetSize((b:GetWidth() - 16) / 4, 14)
		t:SetPoint("TOPLEFT", 8 + (i - 1) * (b:GetWidth() - 16) / 4, -7)
	end
end
function DRAW.pattern(b, key)
	local t = Picture(b, "ARTWORK", ELLES .. "map_p" .. key .. ".png")
	t:SetTexCoord(0, 0.22, 0.01, 0.49)
	t:SetPoint("TOPLEFT", 8, -6)
	t:SetPoint("TOPRIGHT", -8, -6)
	t:SetHeight(17)
	b.Again = function()
		local c = ns.MAPCOLOR[ns.SOURCES.map.get("color") or 1][3]
		t:SetVertexColor(c[1] / 255, c[2] / 255, c[3] / 255)
	end
end
function DRAW.dot(b, key)
	for i, part in ipairs({ "c", "r" }) do
		local t = Picture(b, "ARTWORK", ELLES .. "mark_d" .. key .. "_" .. part .. ".tga", i)
		t:SetSize(34, 34)
		t:SetPoint("CENTER", 0, 8)
		if i == 1 then t:SetVertexColor(0.25, 0.78, 0.92) end
	end
end
function DRAW.arrow(b, key)
	local t = b:CreateTexture(nil, "ARTWORK")
	t:SetSize(36, 36)
	t:SetPoint("CENTER", 0, 8)
	b.Again = function() t:SetTexture(ELLES .. "mark_a" .. key .. "_" .. (ns.SOURCES.marks.get("tint") or 3) .. ".tga", nil, nil, "TRILINEAR") end
end
function DRAW.guide(b, key)
	for i, part in ipairs({ "c", "r" }) do
		local t = Picture(b, "ARTWORK", ELLES .. "mark_g" .. key .. "_" .. part .. ".tga", i)
		t:SetSize(46, 46)
		t:SetPoint("CENTER", 0, 8)
		if i == 1 then t:SetVertexColor(1, 0.96, 0.41) end
	end
end

local function Grid(f, list, cols, tall, card)
	local cards, gap = {}, 8
	local w = (INNER - 22 - gap * (cols - 1)) / cols
	for i, item in ipairs(list) do
		local b = card(item, w, tall)
		b:SetPoint("TOPLEFT", ((i - 1) % cols) * (w + gap), -math.floor((i - 1) / cols) * (tall + gap) - 2)
		cards[i] = b
	end
	f.Refresh = function() for _, b in ipairs(cards) do b.Refresh() if b.Again then b.Again() end end end
	f.tall = math.ceil(#list / cols) * (tall + gap) + 4
	return nil, cards
end

function MAKE.gallery(f, row)
	return Grid(f, row.list, row.cols, row.height, function(item, w, h)
		local b = Card(f, item[2], w, h, function() ns.Set(row, item[1]) end, function() return ns.Get(row) == item[1] end)
		DRAW[row.art](b, item[1])
		return b
	end)
end

function MAKE.presets(f)
	return Grid(f, ns.PRESETS, 6, 66, function(p, w, h)
		local b = Card(f, p[2], w, h, function() ns.UsePreset(p) end, function()
			local db = ns.MenuDB()
			return db.metal == p[3] and db.stone == p[4] and db.accent == p[5]
		end)
		local s, m, a = ns.STONE[p[4]], ns.METAL[p[3]] or BRONZE, ns.ACCENT[p[5]]
		local t = Picture(b, "ARTWORK", MEDIA .. "stone")
		t:SetTexCoord(0.1, 0.5, 0.1, 0.22)
		t:SetPoint("TOPLEFT", 8, -8) t:SetPoint("BOTTOMRIGHT", b, "TOPRIGHT", -8, -40)
		t:SetVertexColor(s[1], s[2], s[3])
		local lit = Picture(b, "ARTWORK", MEDIA .. "stone", 1)
		lit:SetTexCoord(0.1, 0.5, 0.1, 0.22) lit:SetAllPoints(t) lit:SetBlendMode("ADD")
		lit:SetVertexColor(s[1] * 0.7, s[2] * 0.7, s[3] * 0.7)
		for i, y in ipairs({ "TOP", "BOTTOM" }) do
			local bar = Fill(b, "ARTWORK", m[1], m[2], m[3], 1, 2)
			bar:SetHeight(3) bar:SetPoint(y .. "LEFT", t) bar:SetPoint(y .. "RIGHT", t)
		end
		local dot = Picture(b, "ARTWORK", MEDIA .. "round", 3)
		dot:SetSize(12, 12) dot:SetPoint("CENTER", t) dot:SetVertexColor(a[1], a[2], a[3])
		return b
	end)
end

function MAKE.addons(f)
	return Grid(f, ns.ADDONS, 3, 58, function(a, w, h)
		local b
		b = Card(f, "", w, h, function()
			if b.page then ns.ShowPage(b.page) return end
			local open = a[3]()
			if open then menu:Hide() open() end
		end, function() return false end)
		local name, about = Text(b, 14, a[1]), Text(b, 11, a[2], 0.75, 0.72, 0.67)
		name:SetPoint("TOPLEFT", 12, -11)
		about:SetPoint("TOPLEFT", 12, -33)
		local state = Text(b, 11)
		state:SetPoint("TOPRIGHT", -10, -13)
		b.Again = function()
			local on = a[3]() and true or false
			local c = Accent()
			b.page = on and a.page or nil
			name:SetTextColor(c[1], c[2], c[3])
			state:SetText(on and "Open" or "Not here")
			if on then state:SetTextColor(0.5, 0.9, 0.45) else state:SetTextColor(0.6, 0.57, 0.53) end
			b:SetEnabled(on)
			b:SetAlpha(on and 1 or 0.55)
		end
		return b
	end)
end

---------------------------------------------------------------
-- A page: rows in two columns
---------------------------------------------------------------
local TALL = { head = 36, note = 34 }

local function BuildPage(p)
	local f = CreateFrame("Frame", nil, menu.scroll)
	f:SetSize(INNER - 18, 10)
	f.rows, f.pad = {}, {}
	local w = (INNER - 18 - 12) / 2
	local y, col, line = 0, 0, 0
	local function newline() if col == 1 then y = y + line + 6 end col, line = 0, 0 end
	for _, row in ipairs(p.rows) do
		if row.wide then newline() end
		local r = CreateFrame("Frame", nil, f)
		r:SetSize(row.wide and INNER - 18 or w, TALL[row.t] or 42)
		r.row = row
		r.y = y
		r:SetPoint("TOPLEFT", col * (w + 12), -y)
		local plain = not row.wide
		local label, tip, back
		if plain then
			back = Fill(r, "BACKGROUND", 0, 0, 0, 0.36)
			back:SetAllPoints()
			r.back = back
		end
		local taken, pad = MAKE[row.t](r, row)
		for _, b in ipairs(pad or {}) do b.row = r f.pad[#f.pad + 1] = b end
		if plain then
			label = Text(r, 14, row.t == "button" and row.label or row.text)
			label:SetPoint("LEFT", 14, row.tip and 9 or 0)
			label:SetWidth(w - taken - 14)
			label:SetWordWrap(false)
			if row.tip then
				tip = Text(r, 11, row.tip, 0.66, 0.63, 0.58)
				label:ClearAllPoints()
				label:SetPoint("TOPLEFT", 14, -9)
				tip:SetPoint("TOPLEFT", 14, -28)
				tip:SetWidth(w - taken - 14)
				r:SetHeight(#row.tip * 5.6 > w - taken - 14 and 62 or 50)
			end
		end
		f.rows[#f.rows + 1] = r
		local tall = r.tall or r:GetHeight()
		if row.wide then
			r:SetHeight(tall)
			y = y + tall + 6
		else
			line = math.max(line, tall)
			if col == 0 then col = 1 else
				local mate = f.rows[#f.rows - 1]
				mate:SetHeight(line) r:SetHeight(line)
				y = y + line + 6
				col, line = 0, 0
			end
		end
	end
	newline()
	f:SetHeight(y + 8)
	f.Refresh = function()
		for _, r in ipairs(f.rows) do
			if r.Refresh and (not r.row.src or ns.HasSource(r.row.src)) then r.Refresh() end
			if r.row.src then
				local there = ns.HasSource(r.row.src)
				r:SetAlpha(there and 1 or 0.3)
				if not there and not r.shut then
					r.shut = CreateFrame("Frame", nil, r) -- swallows clicks while its addon is away
					r.shut:SetAllPoints()
					r.shut:SetFrameLevel(r:GetFrameLevel() + 20)
					r.shut:EnableMouse(true)
				end
				if r.shut then r.shut:SetShown(not there) end
			end
		end
	end
	return f
end

local function ScrollTo(v)
	local s = menu.scroll
	local far = math.max(0, pages[page.id]:GetHeight() - s:GetHeight())
	v = math.max(0, math.min(far, v))
	s:SetVerticalScroll(v)
	page.at = v
	local bar = menu.bar
	bar:SetShown(far > 0)
	bar.far = far
	if far > 0 then
		local room = s:GetHeight()
		bar.thumb:SetHeight(room * room / (room + far))
		bar.thumb:ClearAllPoints()
		bar.thumb:SetPoint("TOPRIGHT", 0, -v / far * (room - bar.thumb:GetHeight()))
	end
end

local function Flash(row)
	for _, r in ipairs(pages[page.id].rows) do
		if r.row == row then
			ScrollTo(r.y - 60)
			local a, t = Accent(), 1.4
			r:SetScript("OnUpdate", function(_, dt)
				t = t - dt
				if r.back then r.back:SetColorTexture(a[1], a[2], a[3], math.max(0, t) * 0.4) end
				if t <= 0 then
					r:SetScript("OnUpdate", nil)
					if r.back then r.back:SetColorTexture(0, 0, 0, 0.36) end
				end
			end)
		end
	end
end

function ns.ShowPage(id, row)
	local p
	for _, each in ipairs(ns.PAGES) do if each.id == id then p = each end end
	p = p or ns.PAGES[1]
	page = p
	ns.MenuDB().at = p.id
	if drop then drop:Hide() end
	menu.found:Hide()
	for _, f in pairs(pages) do f:Hide() end
	if not pages[p.id] then pages[p.id] = BuildPage(p) end
	menu.scroll:SetScrollChild(pages[p.id])
	pages[p.id]:Show()
	menu.title:SetText(p.title)
	menu.sub:SetText(p.sub)
	ns.ShowPreview(p.preview, menu.view)
	ns.MenuChanged()
	ScrollTo(p.at or 0)
	if row then Flash(row) end
	if menu.PadAgain then menu.PadAgain() end
end

function ns.MenuChanged()
	if not menu or not menu:IsShown() or not page then return end
	local a = Accent()
	for _, b in ipairs(menu.side) do
		local on = b.id == page.id
		b.wash:SetShown(on)
		b.mark:SetShown(on)
		if on then b.text:SetTextColor(1, 0.98, 0.92) b.icon:SetVertexColor(a[1], a[2], a[3])
		else b.text:SetTextColor(0.72, 0.7, 0.65) b.icon:SetVertexColor(0.6, 0.57, 0.52) end
	end
	local away = page.need and not ns.HasSource(page.need)
	menu.hint:SetText(away and (page.need == "win" and "Switch on the BukLasu Windows addon to use this page" or "Switch on the BukLasu Ellesmere addon to use this page")
		or "Every change works at once and saves itself")
	menu.undo:SetEnabled(ns.HasBefore())
	menu.undo:SetAlpha(ns.HasBefore() and 1 or 0.4)
	pages[page.id].Refresh()
	if not away then ns.RefreshPreview() end
end

---------------------------------------------------------------
-- Search
---------------------------------------------------------------
local function Search(text)
	text = text:lower()
	local found = menu.found
	if #text < 2 then found:Hide() return end
	local n = 0
	for _, p in ipairs(ns.PAGES) do
		local section
		for _, row in ipairs(p.rows) do
			if row.t == "head" then section = row.text end
			local name = row.t == "button" and row.label or row.t == "gallery" and section or row.t ~= "head" and row.t ~= "note" and row.text
			local all = name and (name .. " " .. (section or "") .. " " .. p.title .. " " .. (row.tip or "")):lower()
			if all and all:find(text, 1, true) and n < 14 then
				n = n + 1
				local l = found.lines[n]
				if not l then
					l = Clicky(found, 420, 26, nil)
					l:SetPoint("TOPLEFT", 4, -4 - (n - 1) * 26)
					l:SetFrameLevel(found:GetFrameLevel() + 1)
					l.back = Fill(l, "BACKGROUND", 1, 0.8, 0.4, 0.16)
					l.back:SetAllPoints()
					l.back:Hide()
					l.name, l.where = Text(l, 13), Text(l, 11, "", 0.62, 0.6, 0.55)
					l.name:SetPoint("LEFT", 10, 0)
					l.where:SetPoint("RIGHT", -10, 0)
					l:SetScript("OnEnter", function() l.back:Show() end)
					l:SetScript("OnLeave", function() l.back:Hide() end)
					found.lines[n] = l
				end
				l.name:SetText(name)
				l.where:SetText(p.title .. (section and section ~= name and ", " .. section:lower() or ""))
				l:SetScript("OnClick", function()
					menu.search:SetText("")
					menu.search:ClearFocus()
					ns.ShowPage(p.id, row)
				end)
				l:Show()
			end
		end
	end
	for i = n + 1, #found.lines do found.lines[i]:Hide() end
	found.none:SetShown(n == 0)
	found:SetHeight(math.max(1, n) * 26 + 8)
	found.color(MetalColor(), 1)
	found:Show()
end

---------------------------------------------------------------
-- The window
---------------------------------------------------------------
function ns.CenterMenu()
	ns.MenuDB().x, ns.MenuDB().y = nil, nil
	ns.DressMenu()
end

local styled, scaled
function ns.DressMenu()
	if not menu then return end
	local db = ns.MenuDB()
	-- Never larger than the screen: on the Deck it shrinks to fit.
	local fit = math.min(UIParent:GetWidth() / (WIDTH + 30), UIParent:GetHeight() / (HEIGHT + 30))
	local scale = math.min(db.scale, fit)
	if scale ~= scaled then scaled = scale menu:SetScale(scale) end
	menu:ClearAllPoints()
	if db.x then menu:SetPoint("CENTER", UIParent, "CENTER", db.x / scale, db.y / scale) else menu:SetPoint("CENTER") end
	local style = table.concat({ db.metal, db.stone, db.accent, tostring(db.rivets), db.light, db.alpha, db.metalSize }, " ")
	if style == styled then return end
	styled = style
	art.Look(db)
	local a, m = Accent(), MetalColor()
	for _, fn in ipairs(painted) do fn(a, m) end
end

local function Create()
	menu = CreateFrame("Frame", "BukLasuMenuFrame", UIParent)
	menu:Hide()
	menu:SetSize(WIDTH, HEIGHT)
	menu:SetPoint("CENTER")
	menu:SetFrameStrata("HIGH")
	menu:SetToplevel(true)
	menu:EnableMouse(true)
	menu:SetMovable(true)
	menu:SetClampedToScreen(true)
	menu:RegisterForDrag("LeftButton")
	menu:SetScript("OnDragStart", menu.StartMoving)
	menu:SetScript("OnDragStop", function()
		menu:StopMovingOrSizing()
		local s, x, y = menu:GetScale(), menu:GetCenter()
		local ux, uy = UIParent:GetCenter()
		ns.MenuDB().x, ns.MenuDB().y = x * s - ux, y * s - uy
		ns.DressMenu()
	end)
	art = ns.Dress(menu, 0.62, nil, ns.MenuDB())
	tinsert(UISpecialFrames, "BukLasuMenuFrame") -- closes with Escape

	-- Side
	local side = Fill(menu, "BORDER", 0, 0, 0, 0.42)
	side:SetPoint("TOPLEFT", 14, -14)
	side:SetPoint("BOTTOMRIGHT", menu, "BOTTOMLEFT", SIDE + 14, 14)
	local edge = Fill(menu, "BORDER", 1, 1, 1, 1, 1)
	edge:SetWidth(1)
	edge:SetPoint("TOPLEFT", SIDE + 14, -14)
	edge:SetPoint("BOTTOMLEFT", SIDE + 14, 14)
	local logo = Picture(menu, "ARTWORK", MEDIA .. "icon")
	logo:SetSize(40, 40)
	logo:SetPoint("TOPLEFT", 32, -30)
	local name = Text(menu, 23, "BukLasu")
	name:SetPoint("TOPLEFT", 82, -31)
	local version = Text(menu, 11, "Setup " .. (C_AddOns.GetAddOnMetadata(ADDON, "Version") or ""), 0.62, 0.6, 0.55)
	version:SetPoint("TOPLEFT", 83, -57)
	menu.side = {}
	local y, group = 88, nil
	for _, p in ipairs(ns.PAGES) do
		if p.group ~= group then
			group = p.group
			y = y + 10
			local g = Text(menu, 11, group, 0.62, 0.58, 0.5)
			g:SetPoint("TOPLEFT", 32, -y)
			y = y + 18
		end
		local b = Clicky(menu, SIDE - 1, 33, function() ns.ShowPage(p.id) end)
		b:SetPoint("TOPLEFT", 14, -y)
		b.id = p.id
		b.wash = Fill(b, "BACKGROUND", 1, 1, 1, 0.1, 3)
		b.wash:SetAllPoints()
		b.mark = Fill(b, "ARTWORK", 1, 1, 1, 1)
		b.mark:SetWidth(3)
		b.mark:SetPoint("TOPLEFT") b.mark:SetPoint("BOTTOMLEFT")
		b.over = Fill(b, "BACKGROUND", 1, 1, 1, 0.05, 4)
		b.over:SetAllPoints()
		b.over:Hide()
		b.icon = Icon(b, p.icon, 20)
		b.icon:SetPoint("LEFT", 18, 0)
		b.text = Text(b, 14, p.title)
		b.text:SetPoint("LEFT", 48, 0)
		b:SetScript("OnEnter", function() b.over:Show() end)
		b:SetScript("OnLeave", function() b.over:Hide() end)
		menu.side[#menu.side + 1] = b
		y = y + 34
	end
	Paint(function(a, m)
		name:SetTextColor(a[1], a[2], a[3])
		edge:SetColorTexture(m[1], m[2], m[3], 0.5)
		for _, b in ipairs(menu.side) do
			b.wash:SetColorTexture(a[1], a[2], a[3], 0.16)
			b.mark:SetColorTexture(a[1], a[2], a[3], 1)
		end
	end)

	-- Title, search, close
	menu.title = Text(menu, 24)
	menu.title:SetPoint("TOPLEFT", LEFT, -32)
	menu.sub = Text(menu, 13, "", 0.75, 0.72, 0.66)
	menu.sub:SetPoint("TOPLEFT", LEFT + 1, -66)
	Paint(function(a) menu.title:SetTextColor(a[1], a[2], a[3]) end)
	local close = Clicky(menu, 30, 30, function() menu:Hide() end)
	close:SetPoint("TOPRIGHT", -26, -30)
	menu.CloseButton = close
	local x = Icon(close, 14, 20)
	x:SetPoint("CENTER")
	Paint(function(_, m) x:SetVertexColor(m[1], m[2], m[3]) end)
	close:SetScript("OnEnter", function() x:SetVertexColor(1, 0.4, 0.3) end)
	close:SetScript("OnLeave", function() local m = MetalColor() x:SetVertexColor(m[1], m[2], m[3]) end)

	local search = CreateFrame("EditBox", nil, menu)
	menu.search = search
	search:SetSize(240, 28)
	search:SetPoint("RIGHT", close, "LEFT", -12, 0)
	search:SetFont(FONT, 13, "")
	search:SetTextColor(0.95, 0.93, 0.88)
	search:SetTextInsets(32, 8, 0, 0)
	search:SetAutoFocus(false)
	Fill(search, "BACKGROUND", 0.03, 0.028, 0.025, 0.85):SetAllPoints()
	local color = Border(search)
	local glass = Icon(search, 13, 17)
	glass:SetPoint("LEFT", 9, 0)
	local ghost = Text(search, 13, "Find an option", 0.55, 0.52, 0.48)
	ghost:SetPoint("LEFT", 32, 0)
	Paint(function(_, m) color(m, 0.7) glass:SetVertexColor(m[1], m[2], m[3]) end)
	search:SetScript("OnTextChanged", function() ghost:SetShown(search:GetText() == "") Search(search:GetText()) end)
	search:SetScript("OnEscapePressed", function() search:SetText("") search:ClearFocus() end)
	search:SetScript("OnEnterPressed", function()
		local l = menu.found.lines[1]
		if menu.found:IsShown() and l and l:IsShown() then l:Click() end
	end)
	local move = Button(menu, "Move on screen", 140, function() ns.StartMoving() end)
	move:SetPoint("RIGHT", search, "LEFT", -12, 0)
	menu.move = move
	local found = CreateFrame("Frame", nil, menu)
	menu.found = found
	found:SetSize(428, 40)
	found:SetPoint("TOPRIGHT", search, "BOTTOMRIGHT", 0, -3)
	found:SetFrameLevel(menu:GetFrameLevel() + 150)
	found:EnableMouse(true)
	Fill(found, "BACKGROUND", 0.035, 0.032, 0.03, 0.98):SetAllPoints()
	found.color, found.lines = Border(found), {}
	found.none = Text(found, 13, "Nothing with that name", 0.7, 0.67, 0.62)
	found.none:SetPoint("LEFT", 12, 0)
	found:Hide()

	-- Preview
	local view = CreateFrame("Frame", nil, menu)
	menu.view = view
	view:SetSize(INNER, VIEW)
	view:SetPoint("TOPLEFT", LEFT, -VIEWY)
	view:SetClipsChildren(true)
	local rim = CreateFrame("Frame", nil, menu)
	rim:SetAllPoints(view)
	rim:SetFrameLevel(menu:GetFrameLevel() + 90)
	local rimColor = Border(rim, 2)
	Paint(function(_, m) rimColor(m, 0.8) end)

	-- Rows
	local scroll = CreateFrame("ScrollFrame", nil, menu)
	menu.scroll = scroll
	local top = VIEWY + VIEW + 10
	scroll:SetPoint("TOPLEFT", LEFT, -top)
	scroll:SetSize(INNER, HEIGHT - top - 66)
	scroll:EnableMouseWheel(true)
	scroll:SetScript("OnMouseWheel", function(_, by) ScrollTo((page.at or 0) - by * 60) end)
	local bar = CreateFrame("Frame", nil, menu)
	menu.bar = bar
	bar:SetSize(8, HEIGHT - top - 66)
	bar:SetPoint("TOPRIGHT", scroll)
	Fill(bar, "BACKGROUND", 0, 0, 0, 0.4):SetAllPoints()
	bar.thumb = CreateFrame("Frame", nil, bar)
	bar.thumb:SetWidth(8)
	bar.thumb:EnableMouse(true)
	local body = Fill(bar.thumb, "ARTWORK", 1, 1, 1, 1)
	body:SetAllPoints()
	Paint(function(_, m) body:SetColorTexture(m[1], m[2], m[3], 0.9) end)
	bar.thumb:SetScript("OnMouseDown", function()
		local _, from = GetCursorPosition()
		local start, s = page.at or 0, bar:GetEffectiveScale()
		bar:SetScript("OnUpdate", function()
			if not IsMouseButtonDown("LeftButton") then bar:SetScript("OnUpdate", nil) return end
			local _, now = GetCursorPosition()
			ScrollTo(start + (from - now) / s / math.max(1, bar:GetHeight() - bar.thumb:GetHeight()) * bar.far)
		end)
	end)

	-- Footer
	menu.hint = Text(menu, 12, "", 0.68, 0.65, 0.6)
	menu.hint:SetPoint("BOTTOMLEFT", LEFT + 2, 34)
	local reset = Button(menu, "Reset this page", 140, function() ns.ResetPage(page) end)
	reset:SetPoint("BOTTOMRIGHT", -26, 27)
	menu.undo = Button(menu, "Undo changes", 140, function() ns.UndoAll() end)
	menu.undo:SetPoint("RIGHT", reset, "LEFT", -10, 0)

	menu:SetScript("OnShow", function()
		if ns.moved then ns.moved = nil else ns.ForgetBefore() end -- back from moving: it can still be undone
		ns.DressMenu()
	end)
	menu:SetScript("OnHide", function() if drop then drop:Hide() end search:ClearFocus() end)
	menu.padSeen = function(b)
		local r = b.row
		if not r then return end
		local tall, at = menu.scroll:GetHeight(), page.at or 0
		local y = r.y + ((r:GetTop() or 0) - (b:GetTop() or 0))
		if y < at then ScrollTo(y - 10) elseif y + b:GetHeight() > at + tall then ScrollTo(y + b:GetHeight() - tall + 10) end
	end
	menu.padPage = function(by)
		for i, p in ipairs(ns.PAGES) do
			if p == page then return ns.ShowPage(ns.PAGES[(i - 1 + by) % #ns.PAGES + 1].id) end
		end
	end
	ns.UsePad(menu, function()
		if drop and drop:IsShown() then
			local out = {}
			for _, l in ipairs(drop.lines) do out[#out + 1] = l end
			return out
		end
		local out = {}
		for _, b in ipairs(pages[page.id].pad) do out[#out + 1] = b end
		out[#out + 1], out[#out + 2], out[#out + 3] = menu.undo, reset, menu.move
		return out
	end)
end

function ns.OpenMenu(id)
	if not ns.db then return end
	if not menu then Create() end
	menu:Show()
	ns.ShowPage(id or ns.MenuDB().last and ns.MenuDB().at or "home")
end

function ns.TogglePanel()
	if menu and menu:IsShown() then menu:Hide() else ns.OpenMenu() end
end

function ns.HideMenu() menu:Hide() end

BukLasuMenu = { Open = ns.OpenMenu, Toggle = ns.TogglePanel }

SLASH_BUKLASUSETUP1 = "/bsetup"
SLASH_BUKLASUSETUP2 = "/buk"
SlashCmdList.BUKLASUSETUP = ns.TogglePanel
