-- Buttons, texts and lists in the look of the BukLasu menu.
local ADDON, ns = ...

local FONT = "Fonts\\FRIZQT__.TTF"
ns.Face = FONT
-- What the addon is called and its picture. The folder keeps its old name, so nobody loses their settings.
ns.NAME, ns.LOGO = "Path", "Interface\\AddOns\\" .. ADDON .. "\\media\\logo"
local BRONZE = { 0.66, 0.47, 0.26 }
local made, painted, arts = 0, {}, {}
ns.QUALITY = { [0] = { 0.62, 0.62, 0.62 }, { 0.95, 0.95, 0.95 }, { 0.12, 1, 0 }, { 0.2, 0.55, 1 }, { 0.72, 0.32, 1 }, { 1, 0.5, 0 } }

-- The colors chosen in the BukLasu menu are used here too.
function ns.Look() return BukLasuSetupDB and BukLasuSetupDB.menu or ns.LOOK end
function ns.Accent() return ns.ACCENT[ns.Look().accent or "gold"] or ns.ACCENT.gold end
function ns.Metal() return ns.METAL[ns.Look().metal or "bronze"] or BRONZE end
local function Paint(fn) painted[#painted + 1] = fn fn(ns.Accent(), ns.Metal()) end
ns.Paint = Paint
function ns.Repaint()
	for _, art in ipairs(arts) do art.Look(ns.Look()) end
	for _, fn in ipairs(painted) do fn(ns.Accent(), ns.Metal()) end
end

function ns.Text(parent, size, text, r, g, b, line)
	local f = parent:CreateFontString(nil, "OVERLAY")
	f:SetFont(FONT, size, line or "")
	f:SetShadowColor(0, 0, 0, 1)
	f:SetShadowOffset(1, -1)
	f:SetTextColor(r or 0.93, g or 0.91, b or 0.86)
	f:SetJustifyH("LEFT")
	f:SetText(text or "")
	return f
end
local Text = ns.Text

-- The game's own letters have no Polish ones.
local POLISH = "Interface\\AddOns\\" .. ADDON .. "\\fonts\\FiraSansCondensed-Medium.ttf"
function ns.Polish(f, size, line) f:SetFont(POLISH, size, line or "") return f end
function ns.PolishText(parent, size, text, r, g, b)
	local f = ns.Polish(Text(parent, size, "", r, g, b), size)
	f:SetText(text or "")
	return f
end

-- How tall a text with many lines is. It gets a line more than it asks for: the game measures this font a hair
-- too low, and then leaves out the last line, or the only one.
function ns.Tall(f, size)
	f:SetHeight(0)
	local h = math.max(size, f:GetStringHeight() or 0)
	f:SetJustifyV("TOP")
	f:SetHeight(h + size + 4)
	return h
end

function ns.Fill(parent, layer, r, g, b, a, sub)
	local t = parent:CreateTexture(nil, layer or "BACKGROUND", nil, sub or 0)
	t:SetColorTexture(r, g, b, a)
	return t
end
local Fill = ns.Fill

function ns.Border(parent, width)
	local l = {}
	for i = 1, 4 do l[i] = Fill(parent, "BORDER", 1, 1, 1, 1, 2) end
	l[1]:SetPoint("TOPLEFT") l[1]:SetPoint("TOPRIGHT") l[1]:SetHeight(width or 1)
	l[2]:SetPoint("BOTTOMLEFT") l[2]:SetPoint("BOTTOMRIGHT") l[2]:SetHeight(width or 1)
	l[3]:SetPoint("TOPLEFT") l[3]:SetPoint("BOTTOMLEFT") l[3]:SetWidth(width or 1)
	l[4]:SetPoint("TOPRIGHT") l[4]:SetPoint("BOTTOMRIGHT") l[4]:SetWidth(width or 1)
	return function(c, a) for i = 1, 4 do l[i]:SetColorTexture(c[1], c[2], c[3], a or 1) end end
end

function ns.Tip(frame, title, ...)
	local lines = { ... }
	frame:HookScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_TOP")
		GameTooltip:SetText(title, 1, 0.82, 0.12)
		for _, l in ipairs(lines) do GameTooltip:AddLine(l, 0.95, 0.95, 0.95, true) end
		GameTooltip:Show()
	end)
	frame:HookScript("OnLeave", function() GameTooltip:Hide() end)
end

-- Named, because the gamepad presses buttons by their name.
function ns.Button(parent, text, w, run, size, h)
	made = made + 1
	local b = CreateFrame("Button", "BukLasuShoppingButton" .. made, parent)
	b:SetSize(w, h or 26)
	b:RegisterForClicks("LeftButtonUp")
	Fill(b, "BACKGROUND", 0.05, 0.045, 0.04, 0.85):SetAllPoints()
	local glow = Fill(b, "BACKGROUND", 1, 1, 1, 0.12, 1)
	glow:SetPoint("TOPLEFT", 1, -1)
	glow:SetPoint("BOTTOMRIGHT", -1, 1)
	b.over = false
	local color = ns.Border(b)
	b.text = Text(b, size or 13, text)
	b.text:SetPoint("CENTER")
	local function dress()
		local a, m = ns.Accent(), ns.Metal()
		color(b.on and a or m, 0.9)
		glow:SetShown(b.on or b.over)
		glow:SetColorTexture(a[1], a[2], a[3], b.on and 0.24 or 0.16)
		if b.on then b.text:SetTextColor(1, 0.96, 0.85) else b.text:SetTextColor(a[1], a[2], a[3]) end
	end
	function b.Set(on) b.on = on dress() end
	b:SetScript("OnEnter", function() b.over = true dress() end)
	b:SetScript("OnLeave", function() b.over = false dress() end)
	b:SetScript("OnClick", function(self) PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) run(self) end)
	Paint(dress)
	return b
end

function ns.Check(parent, size, run)
	made = made + 1
	local b = CreateFrame("Button", "BukLasuShoppingButton" .. made, parent)
	b:SetSize(size, size)
	b.back = Fill(b, "BACKGROUND", 0.03, 0.028, 0.025, 0.95)
	b.back:SetAllPoints()
	local color = ns.Border(b)
	local mark = b:CreateTexture(nil, "ARTWORK")
	mark:SetTexture("Interface\\Buttons\\UI-CheckBox-Check")
	mark:SetPoint("CENTER", 1, 0)
	mark:SetSize(size * 1.35, size * 1.35)
	b.mark = mark
	local part = Fill(b, "ARTWORK", 1, 0.82, 0.12, 0.95)
	part:SetPoint("TOPLEFT", size * 0.28, -size * 0.28)
	part:SetPoint("BOTTOMRIGHT", -size * 0.28, size * 0.28)
	part:Hide()
	-- half: some of the things inside. got: already bought, a green tick without the square.
	local got
	local function dress() color(ns.Metal(), got and 0 or 0.9) end
	function b.Set(on, half, done)
		got = done
		mark:SetShown(on and not half or done or false)
		part:SetShown(half and not done or false)
		mark:SetVertexColor(done and 0.45 or 1, 1, done and 0.45 or 1)
		mark:SetDesaturated(done or false)
		b.back:SetShown(not done)
		dress()
	end
	Paint(dress)
	b:SetScript("OnClick", function(self) PlaySound(SOUNDKIT.IG_MAINMENU_OPTION_CHECKBOX_ON) run(self) end)
	return b
end

function ns.Icon(parent, size)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(size, size)
	f.tex = f:CreateTexture(nil, "ARTWORK")
	f.tex:SetPoint("TOPLEFT", 1, -1)
	f.tex:SetPoint("BOTTOMRIGHT", -1, 1)
	f.tex:SetTexCoord(0.07, 0.93, 0.07, 0.93)
	f.color = ns.Border(f, size > 40 and 2 or 1)
	return f
end

-- A window: stone, riveted metal, moved by any free place, its place remembered. One that stays is closed only by hand, the others with Escape too.
function ns.Window(name, w, h, most, stays)
	local f = CreateFrame("Frame", name, UIParent)
	f:Hide()
	f:SetSize(w, h)
	f:SetPoint("CENTER")
	f:SetFrameStrata("HIGH")
	f:SetToplevel(true)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	local function place()
		local at = ns.db.places and ns.db.places[name]
		f:ClearAllPoints()
		if at then f:SetPoint("CENTER", UIParent, "CENTER", at[1] / f:GetScale(), at[2] / f:GetScale()) else f:SetPoint("CENTER") end
	end
	function f.Size(percent)
		-- Never larger than the screen: on the Deck it shrinks to fit.
		local fit = math.min(UIParent:GetWidth() / (w + 30), UIParent:GetHeight() / (h + 30))
		f:SetScale(math.min((percent or 100) / 100, fit))
		place()
	end
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", function()
		f:StopMovingOrSizing()
		local x, y = f:GetCenter()
		local px, py = UIParent:GetCenter()
		ns.db.places = ns.db.places or {}
		ns.db.places[name] = { x * f:GetScale() - px, y * f:GetScale() - py }
		place()
	end)
	arts[#arts + 1] = ns.Dress(f, most or 0.5, nil, ns.Look())
	if stays then
		-- The game closes its special windows whenever another one opens, so this one is not among them; the pad's cursor is told of it by hand.
		f:HookScript("OnShow", function() if ConsolePort and ConsolePort.AddInterfaceCursorFrame then pcall(ConsolePort.AddInterfaceCursorFrame, ConsolePort, f) end end)
	else
		tinsert(UISpecialFrames, name)
	end
	return f
end

---------------------------------------------------------------
-- A list to choose from
---------------------------------------------------------------
local drop
function ns.Drop(from, items) -- { text, run, on }
	if drop and drop:IsShown() and drop.from == from then drop:Hide() return end
	if not drop then
		drop = CreateFrame("Button", "BukLasuShoppingDrop", UIParent)
		drop:SetAllPoints(UIParent)
		drop:SetFrameStrata("FULLSCREEN_DIALOG")
		drop:RegisterForClicks("AnyUp")
		drop:SetScript("OnClick", drop.Hide)
		drop.box = CreateFrame("Frame", nil, drop)
		Fill(drop.box, "BACKGROUND", 0.06, 0.055, 0.05, 0.98):SetAllPoints()
		local color = ns.Border(drop.box)
		Paint(function(_, m) color(m, 1) end)
		drop.rows = {}
		tinsert(UISpecialFrames, "BukLasuShoppingDrop")
	end
	drop.from = from
	local w = math.max(from:GetWidth(), 190)
	for i, it in ipairs(items) do
		local b = drop.rows[i]
		if not b then
			b = ns.Button(drop.box, "", w, function(self) drop:Hide() self.run() end)
			drop.rows[i] = b
		end
		b.run = it[2]
		b.text:SetText(it[1])
		b:SetWidth(w - 8)
		b.Set(it[3] or false)
		b:ClearAllPoints()
		b:SetPoint("TOPLEFT", 4, -4 - (i - 1) * 28)
		b:Show()
	end
	for i = #items + 1, #drop.rows do drop.rows[i]:Hide() end
	drop.box:SetScale(from:GetEffectiveScale() / UIParent:GetEffectiveScale())
	drop.box:SetSize(w, #items * 28 + 6)
	drop.box:ClearAllPoints()
	drop.box:SetPoint("TOPLEFT", from, "BOTTOMLEFT", 0, -2)
	drop:Show()
end

-- The level between the arrows: a click unfolds all sixty, a click on one goes straight there.
local grid
function ns.LevelButton(parent)
	local b = ns.Button(parent, "", 108, function(self)
		if grid and grid:IsShown() then grid:Hide() return end
		if not grid then
			grid = CreateFrame("Button", "BukLasuShoppingLevels", UIParent)
			grid:SetAllPoints(UIParent)
			grid:SetFrameStrata("FULLSCREEN_DIALOG")
			grid:RegisterForClicks("AnyUp")
			grid:SetScript("OnClick", grid.Hide)
			grid.box = CreateFrame("Frame", nil, grid)
			grid.box:SetSize(10 * 34 + 8, 6 * 30 + 6)
			Fill(grid.box, "BACKGROUND", 0.06, 0.055, 0.05, 0.98):SetAllPoints()
			local color = ns.Border(grid.box)
			Paint(function(_, m) color(m, 1) end)
			grid.all = {}
			for i = 1, 60 do
				local one = ns.Button(grid.box, tostring(i), 32, function() grid:Hide() ns.GoLevel(i) end)
				one:SetPoint("TOPLEFT", 5 + (i - 1) % 10 * 34, -4 - math.floor((i - 1) / 10) * 30)
				grid.all[i] = one
			end
			tinsert(UISpecialFrames, "BukLasuShoppingLevels")
		end
		local char = ns.Who()
		for i, one in ipairs(grid.all) do
			one.Set(i == ns.Level(char))
			one.text:SetText(not char.look and i == char.level and ("|cff7fe07f%d|r"):format(i) or i) -- green: its own level
		end
		grid.box:SetScale(self:GetEffectiveScale() / UIParent:GetEffectiveScale())
		grid.box:ClearAllPoints()
		grid.box:SetPoint("TOP", self, "BOTTOM", 0, -2)
		grid:Show()
	end, 14)
	function b.Tell(char) b.text:SetText(("%sLevel %d|r"):format((ns.ahead or 0) ~= 0 and "|cff7fd4ff" or "|cfff2ede0", ns.Level(char))) end
	return b
end

---------------------------------------------------------------
-- A scrolling page with a thin bar
---------------------------------------------------------------
function ns.Scroll(parent, w)
	local s = CreateFrame("ScrollFrame", nil, parent)
	s.page = CreateFrame("Frame", nil, s)
	s.page:SetSize(w, 10)
	s:SetScrollChild(s.page)
	local bar = CreateFrame("Slider", nil, parent)
	bar:SetOrientation("VERTICAL")
	bar:SetPoint("TOPLEFT", s, "TOPRIGHT", 6, 0)
	bar:SetPoint("BOTTOMLEFT", s, "BOTTOMRIGHT", 6, 0)
	bar:SetWidth(8)
	Fill(bar, "BACKGROUND", 0, 0, 0, 0.5):SetAllPoints()
	bar:SetThumbTexture("Interface\\Buttons\\WHITE8X8")
	bar:GetThumbTexture():SetSize(8, 46)
	Paint(function(_, m) bar:GetThumbTexture():SetVertexColor(m[1], m[2], m[3]) end)
	bar:SetScript("OnValueChanged", function(_, v) s:SetVerticalScroll(v) end)
	s:EnableMouseWheel(true)
	s:SetScript("OnMouseWheel", function(_, d) bar:SetValue(bar:GetValue() - d * 60) end)
	function s.Fit(tall)
		s.page:SetHeight(math.max(tall, 1))
		local more = math.max(0, tall - s:GetHeight())
		s.more = more
		bar:SetMinMaxValues(0, more)
		bar:SetShown(more > 0)
		if bar:GetValue() > more then bar:SetValue(more) end
	end
	bar:SetMinMaxValues(0, 0)
	bar:SetValue(0)
	s.bar = bar
	return s
end

---------------------------------------------------------------
-- A line of text to copy
---------------------------------------------------------------
local copy
function ns.ShowCopy(title, text, how)
	if not copy then
		copy = ns.Window("BukLasuShoppingCopy", 520, 120, 0.3)
		copy:SetFrameStrata("DIALOG")
		copy.title = Text(copy, 13)
		copy.title:SetPoint("TOPLEFT", 26, -24)
		Paint(function(a) copy.title:SetTextColor(a[1], a[2], a[3]) end)
		local box = CreateFrame("EditBox", "BukLasuShoppingCopyBox", copy)
		box:SetFont(FONT, 14, "")
		box:SetPoint("TOPLEFT", 30, -54)
		box:SetPoint("RIGHT", -30, 0)
		box:SetHeight(28)
		box:SetAutoFocus(false)
		box:SetScript("OnEscapePressed", function() copy:Hide() end)
		box:SetScript("OnTextChanged", function(self, user) if user then self:SetText(copy.line) self:HighlightText() end end)
		box:SetScript("OnKeyUp", function(_, key)
			if key == "C" and (IsControlKeyDown() or IsMetaKeyDown()) then C_Timer.After(0.1, function() copy:Hide() end) end
		end)
		Fill(box, "BACKGROUND", 0, 0, 0, 0.6):SetAllPoints()
		copy.box = box
		copy.how = ns.Polish(Text(copy, 14, nil, 0.85, 0.83, 0.77), 14)
		copy.how:SetPoint("TOPLEFT", 28, -94)
		copy.how:SetWidth(464)
		copy.how:SetJustifyH("LEFT")
		CreateFrame("Button", nil, copy, "UIPanelCloseButton"):SetPoint("TOPRIGHT", -8, -8)
	end
	copy.line = text
	copy.Size(ns.db.scale)
	copy.title:SetText(title)
	copy.how:SetText(how or "")
	copy:SetHeight(how and 186 or 120)
	copy:Show()
	copy.box:SetText(text)
	copy.box:SetFocus()
	copy.box:HighlightText()
end
