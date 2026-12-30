-- Moving things on the real screen: the menu steps aside, everything movable gets a frame to grab.
local ADDON, ns = ...

local ELLES = "Interface\\AddOns\\BukLasuEllesmere\\media\\"
local screen, bar, chosen, back
local movers = {}

local function Accent() return ns.ACCENT[ns.MenuDB().accent] or ns.ACCENT.gold end
local function Row(id, key) return { src = "spot", key = id .. "." .. key, t = "place" } end

---------------------------------------------------------------
-- What can be moved: the game's texts and icons, and the arrow to a friend
---------------------------------------------------------------
local function Things()
	local list, win, elles = {}, ns.Win(), ns.Elles()
	for _, s in ipairs(win and win.SPOTS or {}) do
		list[#list + 1] = { id = s.id, label = s.label, point = s.point, min = 0.4, max = 2.5,
			place = function() return win.SpotPlace(s.id) end,
			scale = function() return win.GetSpot(s.id, "scale") or 1 end,
			hidden = function() return win.GetSpot(s.id, "hide") or false end,
			taken = function() return win.SpotTaken(s.id) end,
			put = function(x, y) ns.Set(Row(s.id, "pos"), { x, y }) end,
			size = function(v)
				local x, y = win.SpotPlace(s.id) -- pinned, so that it grows in its place
				if not win.GetSpot(s.id, "pos") then ns.Set(Row(s.id, "pos"), { x, y }) end
				ns.Set(Row(s.id, "scale"), v)
			end,
			hide = function(v) ns.Set(Row(s.id, "hide"), v) end,
			reset = function() for _, k in ipairs({ "pos", "scale", "hide" }) do ns.Set(Row(s.id, k), nil) end end }
	end
	if elles then
		local function set(k, v) ns.Set({ src = "marks", key = k, t = "place" }, v) end
		list[#list + 1] = { id = "guide", label = "Arrow to a friend", point = "TOPRIGHT", min = 0.2, max = 3,
			place = function()
				local w, h = elles.Marks.RowWidth(elles.Marks.DB().row and 4 or 1), 132
				local x, y, s = elles.Marks.GuidePlace()
				s = s or 1
				return x + w * s / 2, y + h * s, w, h
			end,
			scale = function() return elles.Marks.DB().guideSize / 100 end,
			hidden = function() return not elles.Marks.DB().guide end,
			taken = function() return false end,
			put = function(x, y)
				local db = elles.Marks.DB()
				local s = db.guideSize / 100
				set("at", { (x - UIParent:GetWidth() / 2) / s - elles.Marks.RowWidth(db.row and 4 or 1) / 2, y / s - 132 })
			end,
			size = function(v) set("guideSize", v * 100) end,
			hide = function(v) set("guide", not v) end,
			reset = function() elles.Marks.ResetGuide() set("at", nil) set("guideSize", 80) set("guide", true) end }
	end
	return list
end

---------------------------------------------------------------
-- Samples, so that there is something to see while nothing happens in the game
---------------------------------------------------------------
local WORDS = { warn = { "Not enough mana", 18, 1, 0.12, 0.1 }, zone = { "Orgrimmar", 34, 1, 0.1, 0.1 },
	raid = { "Pull in 5", 24, 1, 0.3, 0 }, boss = { "Ragnaros emerges!", 22, 1, 0.85, 0.3 } }

local function Sample(m, id)
	local words = WORDS[id]
	if words then
		local t = ns.Text(m.body, words[2], words[1], words[3], words[4], words[5])
		t:SetPoint("CENTER", 0, 0)
	elseif id == "guide" then
		local all = {}
		function m.Again()
			local db = ns.Elles().Marks.DB()
			for i = 1, 4 do
				local g = all[i] or ns.GuideArt(m.body)
				all[i] = g
				g.Refresh()
				g:Show()
				g:ClearAllPoints()
				g:SetPoint("TOPLEFT", (i - 1) * (96 + db.guideGap) - 7, 0)
				if i > 1 and not db.row then g:Hide() end
			end
		end
	else
		local first = id == "buffs" and 0 or 6
		for i = 1, 6 do
			local t = m.body:CreateTexture(nil, "ARTWORK")
			t:SetTexture(GetActionTexture and GetActionTexture(i + first) or "Interface\\Icons\\INV_Misc_QuestionMark")
			t:SetSize(30, 30)
			t:SetPoint("TOPRIGHT", -4 - (i - 1) * 38, -4)
			if id == "debuffs" then
				local r = ns.Fill(m.body, "BORDER", 0.8, 0.1, 0.1, 1)
				r:SetPoint("TOPLEFT", t, -2, 2) r:SetPoint("BOTTOMRIGHT", t, 2, -2)
			end
		end
	end
end

---------------------------------------------------------------
local function Refresh()
	if not screen or not screen:IsShown() then return end
	local a = Accent()
	for _, m in ipairs(movers) do
		local x, y, w, h = m.thing.place()
		local s, hidden = m.thing.scale(), m.thing.hidden()
		m:SetSize(w * s, h * s)
		m.body:SetScale(s)
		m.body:SetSize(w, h)
		if not m.dragging then
			m:ClearAllPoints()
			m:SetPoint(m.thing.point, UIParent, "BOTTOMLEFT", x, y)
		end
		local picked = m == chosen
		m.edge(picked and a or { 0.75, 0.55, 0.32 }, picked and 1 or 0.7)
		m.back:SetColorTexture(0.05, 0.045, 0.04, picked and 0.6 or 0.4)
		m.body:SetAlpha(hidden and 0.25 or 1)
		m.name:SetText(m.thing.label .. (hidden and " (hidden)" or m.thing.taken() and " (hidden by another addon)" or ""))
		if picked then m.name:SetTextColor(a[1], a[2], a[3]) else m.name:SetTextColor(0.9, 0.87, 0.8) end
		m:SetFrameLevel(screen:GetFrameLevel() + (picked and 60 or 10))
		if m.Again then m.Again() end
	end
	if chosen then
		bar.title:SetText(chosen.thing.label)
		bar.title:SetTextColor(a[1], a[2], a[3])
		bar.percent:SetText(("%d%%"):format(chosen.thing.scale() * 100 + 0.5))
		bar.hide.text:SetText(chosen.thing.hidden() and "Show" or "Hide")
	end
	bar.grid.text:SetText(ns.MenuDB().grid and "Grid: on" or "Grid: off")
	screen.lines:SetShown(ns.MenuDB().grid and true or false)
end

local function Pick(m) chosen = m Refresh() end

local function Snap(v, step) return math.floor(v / step + 0.5) * step end

-- With the grid on it jumps by 10 and sticks to the middle of the screen.
local function Put(m, x, y)
	local W, H = UIParent:GetWidth(), UIParent:GetHeight()
	local w, h = m:GetSize()
	local mid = m.thing.point == "TOP" and x or x - w / 2
	if ns.MenuDB().grid then
		if math.abs(mid - W / 2) < 9 then x = x + W / 2 - mid else x = Snap(x, 10) end
		y = Snap(y, 10)
	end
	local left = m.thing.point == "TOP" and x - w / 2 or x - w
	if left < 0 then x = x - left end
	if left + w > W then x = x - (left + w - W) end
	return x, math.max(math.min(h, H), math.min(H, y))
end

local function Size(m, by)
	local v = math.max(m.thing.min, math.min(m.thing.max, Snap(m.thing.scale() + by, 0.05)))
	m.thing.size(v)
	Refresh()
end

local function Nudge(dx, dy) return function()
	if not chosen then return end
	local x, y = chosen.thing.place()
	local grid = ns.MenuDB().grid and 10 or 1
	chosen.thing.put(Put(chosen, x + dx * grid, y + dy * grid))
	Refresh()
end end

local function Mover(thing)
	local m = CreateFrame("Button", "BukLasuMover_" .. thing.id, screen)
	m.thing = thing
	m:RegisterForClicks("RightButtonUp")
	m:EnableMouseWheel(true)
	m.back = ns.Fill(m, "BACKGROUND", 0, 0, 0, 0.4)
	m.back:SetAllPoints()
	m.edge = ns.Border(m, 2)
	m.body = CreateFrame("Frame", nil, m)
	m.body:SetPoint("CENTER")
	Sample(m, thing.id)
	local tag = CreateFrame("Frame", nil, m)
	tag:SetSize(10, 14)
	tag:SetPoint("BOTTOMLEFT", m, "TOPLEFT", 2, 2)
	tag:SetFrameLevel(m:GetFrameLevel() + 5)
	m.name = ns.Text(tag, 12, thing.label)
	m.name:SetPoint("LEFT")
	m:SetScript("OnMouseDown", function(_, button)
		Pick(m)
		if button ~= "LeftButton" then return end
		local s = UIParent:GetEffectiveScale()
		local cx, cy = GetCursorPosition()
		local x, y = thing.place()
		m:SetScript("OnUpdate", function()
			local nx, ny = GetCursorPosition()
			local dx, dy = (nx - cx) / s, (ny - cy) / s
			if not IsMouseButtonDown("LeftButton") then
				m:SetScript("OnUpdate", nil)
				if m.dragging then
					m.dragging = nil
					thing.put(m.nx, m.ny)
				end
				Refresh()
			elseif m.dragging or math.abs(dx) + math.abs(dy) > 3 then
				m.dragging = true
				m.nx, m.ny = Put(m, x + dx, y + dy)
				m:ClearAllPoints()
				m:SetPoint(thing.point, UIParent, "BOTTOMLEFT", m.nx, m.ny)
			end
		end)
	end)
	m:SetScript("OnMouseWheel", function(_, by) chosen = m Size(m, by * 0.05) end)
	m:SetScript("OnClick", function() thing.reset() Refresh() end) -- right button
	return m
end

local function Create()
	screen = CreateFrame("Frame", "BukLasuMoveScreen", UIParent)
	screen:Hide()
	screen:SetAllPoints(UIParent)
	screen:SetFrameStrata("FULLSCREEN")
	-- Not mouse-enabled: open game windows below can be pulled and moved at the same time.
	screen.lines = CreateFrame("Frame", nil, screen)
	screen.lines:SetAllPoints()
	local all = {}
	local function lines()
		local W, H, n = UIParent:GetWidth(), UIParent:GetHeight(), 0
		local function line(x, y, strong)
			n = n + 1
			local t = all[n] or ns.Fill(screen.lines, "BACKGROUND", 1, 1, 1, 1)
			all[n] = t
			t:SetColorTexture(1, 0.85, 0.55, strong and 0.6 or 0.13)
			t:ClearAllPoints()
			if x then t:SetSize(1, H) t:SetPoint("BOTTOMLEFT", x, 0) else t:SetSize(W, 1) t:SetPoint("BOTTOMLEFT", 0, y) end
			t:Show()
		end
		for i = 1, math.floor(W / 2 / 50) do line(W / 2 + i * 50) line(W / 2 - i * 50) end
		for i = 1, math.floor(H / 2 / 50) do line(nil, H / 2 + i * 50) line(nil, H / 2 - i * 50) end
		line(W / 2, nil, true) line(nil, H / 2, true)
		for i = n + 1, #all do all[i]:Hide() end
	end

	bar = CreateFrame("Frame", "BukLasuMoveBar", screen)
	bar:SetSize(720, 124)
	bar:SetPoint("BOTTOM", 0, 150)
	bar:SetFrameLevel(screen:GetFrameLevel() + 120)
	bar:EnableMouse(true)
	bar:SetMovable(true)
	bar:SetClampedToScreen(true)
	bar:RegisterForDrag("LeftButton")
	bar:SetScript("OnDragStart", bar.StartMoving)
	bar:SetScript("OnDragStop", bar.StopMovingOrSizing)
	bar.art = ns.Dress(bar, 0.4, nil, ns.MenuDB())
	bar.title = ns.Text(bar, 18)
	bar.title:SetPoint("TOPLEFT", 26, -22)
	local help = ns.Text(bar, 12, "Drag: move     Wheel: size     Right click: as the game has it", 0.75, 0.72, 0.66)
	help:SetPoint("TOPRIGHT", -26, -25)

	local function button(text, w, run)
		local b = ns.Button(bar, text, w, run)
		return b
	end
	local x = 26
	local function place(b, gap) b:SetPoint("BOTTOMLEFT", x, 26) x = x + b:GetWidth() + (gap or 5) end
	local list = {}
	local function add(text, w, run, gap)
		local b = button(text, w, run)
		place(b, gap)
		list[#list + 1] = b
		return b
	end
	add("Next", 58, function()
		for i, m in ipairs(movers) do if m == chosen then return Pick(movers[i % #movers + 1]) end end
	end, 12)
	add("-", 28, function() if chosen then Size(chosen, -0.05) end end, 0)
	bar.percent = ns.Text(bar, 14)
	bar.percent:SetPoint("BOTTOM", bar, "BOTTOMLEFT", x + 28, 32)
	x = x + 56
	add("+", 28, function() if chosen then Size(chosen, 0.05) end end, 12)
	for i, d in ipairs({ { 16, -1, 0 }, { 16, 1, 0 }, { 15, 0, 1 }, { 15, 0, -1 } }) do
		local b = add("", 28, Nudge(d[2], d[3]), i == 4 and 12 or 3)
		local t = ns.Icon(b, d[1], 14)
		t:SetPoint("CENTER")
		if i == 1 then t:SetTexCoord(1, 7 / 8, 0.5, 1) elseif i == 3 then t:SetTexCoord(6 / 8, 7 / 8, 1, 0.5) end -- the same arrows, mirrored
	end
	bar.hide = add("Hide", 62, function() if chosen then chosen.thing.hide(not chosen.thing.hidden()) Refresh() end end)
	add("Reset", 62, function() if chosen then chosen.thing.reset() Refresh() end end, 12)
	bar.grid = add("Grid", 84, function() ns.MenuDB().grid = not ns.MenuDB().grid Refresh() end, 12)
	bar.done = add("Done", 84, function() screen:Hide() end)
	screen.CloseButton = bar.done

	screen:SetScript("OnShow", function() lines() bar.art.Look(ns.MenuDB()) end)
	screen:SetScript("OnHide", function()
		local win = ns.Win()
		if win then win.edgesOn = nil win.RefreshHandles() end
		if back then
			back = nil
			ns.moved = true
			ns.OpenMenu()
		end
	end)
	screen:RegisterEvent("PLAYER_REGEN_DISABLED") -- a fight: out of the way at once
	screen:SetScript("OnEvent", function() if screen:IsShown() then back = nil screen:Hide() end end)
	tinsert(UISpecialFrames, "BukLasuMoveScreen")
	ns.UsePad(screen, function() return list end)
end

function ns.StartMoving()
	if InCombatLockdown() then return ns.Say("wait until combat ends") end
	local things = Things()
	if #things == 0 then return ns.Say("switch on the BukLasu Windows addon first") end
	if ns.MenuDB().grid == nil then ns.MenuDB().grid = true end
	if not screen then Create() end
	for i, t in ipairs(things) do movers[i] = movers[i] or Mover(t) end
	chosen = chosen or movers[1]
	ns.HideMenu()
	back = true
	local win = ns.Win()
	if win then win.edgesOn = true win.RefreshHandles() end
	screen:Show()
	Refresh()
end
ns.RefreshMoving = Refresh
