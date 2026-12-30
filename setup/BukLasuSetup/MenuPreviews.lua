-- The live picture on top of each page. Everything reads the settings again on Refresh,
-- so a change is seen here before (and while) it is seen in the game.
local ADDON, ns = ...

local MEDIA = "Interface\\AddOns\\" .. ADDON .. "\\media\\"
local ELLES = "Interface\\AddOns\\BukLasuEllesmere\\media\\"
local LABEL = "Interface\\AddOns\\EllesmereUI\\media\\fonts\\EUI Highway Black.ttf"
local FACE = { game = "Fonts\\FRIZQT__.TTF", clear = "Interface\\AddOns\\BukLasuWindows\\fonts\\FiraSansCondensed-Medium.ttf",
	arial = "Fonts\\ARIALN.TTF", morpheus = "Fonts\\MORPHEUS.TTF", skurri = "Fonts\\skurri.ttf" }
local Text, Fill, Picture, Border = ns.Text, ns.Fill, ns.Picture, ns.Border
local pi, sin, cos, floor, min, max = math.pi, math.sin, math.cos, math.floor, math.min, math.max
local W, H = 814, 206

local function get(src, key, def)
	if not ns.HasSource(src) then return def end
	local v = ns.SOURCES[src].get(key)
	if v == nil then return def end
	return v
end

local function Frame(parent, w, h, level)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(w, h)
	if level then f:SetFrameLevel(parent:GetFrameLevel() + level) end
	return f
end

local function Scene(f, dark)
	local t = Picture(f, "BACKGROUND", MEDIA .. "scene.png")
	t:SetTexCoord(0, 0.8, 0.06, 0.465)
	t:SetAllPoints()
	if dark then t:SetVertexColor(dark, dark, dark) end
end

local function LabelText(parent, size, text)
	local f = Text(parent, size, text)
	if not f:SetFont(LABEL, size, "OUTLINE") then f:SetFont(FACE.game, size, "OUTLINE") end
	return f
end

local function Caption(f, text, x)
	local t = Text(f, 11, text, 0.85, 0.8, 0.7)
	t:SetPoint("BOTTOM", f, "BOTTOMLEFT", x, 8)
	return t
end

---------------------------------------------------------------
-- Pieces shared by several previews
---------------------------------------------------------------
-- The map as BukLasu Ellesmere draws it, 512 units wide, with 62% of a level.
local CELLS = 80
local function Corner(t, i, x, y) t:SetVertexOffset(i, x + (i <= 2 and 1 or -1), y + (i % 2 == 1 and -1 or 1)) end
local function Bend(t, f0, f1, r0, r1)
	local a, b = f0 * 2 * pi, f1 * 2 * pi
	Corner(t, 1, -r0 * sin(a), -r0 * cos(a)) Corner(t, 2, -r1 * sin(a), -r1 * cos(a))
	Corner(t, 3, -r0 * sin(b), -r0 * cos(b)) Corner(t, 4, -r1 * sin(b), -r1 * cos(b))
end
local TABS = { { "clock", "21:37", 0 }, { "exp", "62.0%", "EXP" }, { "armor", "94%", 1 }, { "bags", "23/88", 2 }, { "gold", "1 204", 3 }, { "rep", "71%", "REP" }, { "zone", "Orgrimmar" } }
local PLATE = { zone = "Orgrimmar", coords = "48.2  71.5", clock = "21:37", gold = "1 204g", rep = "8.4k / 12k", armor = "94%", bags = "23/88", none = "" }

function ns.MapArt(parent, sixty)
	local m = Frame(parent, 512, 512)
	local function art(file, layer, sub, size)
		local t = m:CreateTexture(nil, layer, nil, sub)
		if file then t:SetTexture(ELLES .. "map_" .. file .. ".png", nil, nil, "TRILINEAR") end
		t:SetSize(size, size)
		t:SetPoint("CENTER")
		return t
	end
	local land = Picture(m, "BACKGROUND", MEDIA .. "groundr.png")
	land:SetVertexColor(0.75, 0.75, 0.75)
	land:SetPoint("CENTER")
	local bg, inner, frame = art("bg", "BORDER", -1, 344), art("in", "ARTWORK", 0, 344), art(nil, "ARTWORK", 1, 512)
	m.land = land
	local ring = {}
	for i = 1, CELLS do
		local c = {}
		for j, layer in ipairs({ "flat", "pattern", "glow" }) do
			local t = m:CreateTexture(nil, "BORDER", nil, j)
			t:SetSize(2, 2)
			t:SetPoint("CENTER")
			if j == 1 then t:SetTexture(ELLES .. "map_flat.png") end
			if j == 3 then t:SetBlendMode("ADD") end
			Bend(t, (i - 1) / CELLS, i / CELLS, 127, 154)
			c[j] = t
		end
		ring[i] = c
	end
	local plates = { LabelText(m, 21), LabelText(m, 17) }
	local tabs = {}
	for i, k in ipairs(TABS) do
		local t = Frame(m, 128, 38)
		t:SetFrameLevel(max(0, m:GetFrameLevel() - 1))
		t.art = t:CreateTexture(nil, "BACKGROUND")
		t.art:SetTexture(ELLES .. "map_tab.png")
		t.art:SetSize(144, 48)
		t.art:SetPoint("CENTER")
		if type(k[3]) == "number" then
			local icon = t:CreateTexture(nil, "ARTWORK")
			icon:SetTexture(ELLES .. "map_icons.png")
			icon:SetTexCoord(k[3] / 4, (k[3] + 1) / 4, 0, 1)
			icon:SetSize(28, 28)
			icon:SetPoint("CENTER", t, "LEFT", 25, 0)
		elseif k[3] then
			local l = LabelText(t, 14, k[3])
			l:SetPoint("CENTER", t, "LEFT", 26, 0)
			l:SetTextColor(1, 0.84, 0.43)
		end
		local text = LabelText(t, k[1] == "zone" and 13 or 18, k[2])
		text:SetPoint("CENTER", t, "LEFT", k[1] == "zone" and 47 or 67, 0)
		tabs[i] = t
		t.text = text
	end
	local extras = {}
	for i, a in ipairs({ 76, 104, 90 }) do
		local b = Frame(m, 42, 42, 6)
		for j, file in ipairs({ "disk", "socket" }) do
			local t = b:CreateTexture(nil, j == 1 and "BACKGROUND" or "OVERLAY")
			t:SetTexture(ELLES .. "map_" .. file .. ".png")
			t:SetAllPoints()
			if j == 2 then b.socket = t end
		end
		b:SetPoint("CENTER", sin(a * pi / 180) * 198, cos(a * pi / 180) * 198)
		extras[i] = b
	end
	local logo = Picture(extras[3], "ARTWORK", MEDIA .. "icon")
	logo:SetSize(26, 26)
	logo:SetPoint("CENTER")
	m.button = extras[3]
	local letters = { "C", "T" }
	for i = 1, 2 do
		local t = LabelText(extras[i], 16, letters[i])
		t:SetPoint("CENTER")
	end

	-- at60: show it as at level 60, where the ring and the plates have their own settings.
	function m.Refresh(at60)
		local on, shape = get("map", "on", true), get("map", "frame", 1)
		frame:SetTexture(ELLES .. "map_f" .. shape .. ".png", nil, nil, "TRILINEAR")
		local what = at60 and get("map", "ring60", "none") or "exp"
		local rung = on and what ~= "none"
		frame:SetShown(on) inner:SetShown(rung) bg:SetShown(rung)
		m.radius = rung and 124 or 155
		land:SetSize(m.radius * 2, m.radius * 2)
		local color = ns.MAPCOLOR[get("map", "color", 1)]
		local file = ELLES .. "map_p" .. get("map", "pattern", 2) .. ".png"
		local power = ({ 0.38, 0.68, 1 })[get("map", "power", 3)]
		for i, c in ipairs(ring) do
			local f, col, show = (i - 0.5) / CELLS, color, rung
			local v, dim = f / 0.62, false
			if what == "exp" then
				if f > 0.62 then dim, v = true, 0.55 end
				if f > 0.8 then show = false end
			elseif what == "rep" then
				col = ns.MAPCOLOR[9]
				v = f / 0.7
				show = show and f < 0.7
			else -- durability on the left, bags on the right
				if f <= 0.47 then col, v = ns.MAPCOLOR[5], f / 0.47 elseif f >= 0.87 then col, v = ns.MAPCOLOR[4], (1 - f) / 0.13 else show = false end
			end
			for _, t in ipairs(c) do t:SetShown(show) end
			if show then
				v = min(0.9999, max(0, v)) * 2
				local a, b, k = col[1 + floor(v)], col[2 + floor(v)], v % 1
				local s = (dim and 0.3 or 1) * 1.2 / 255
				local r, g, bl = min(1, (a[1] + (b[1] - a[1]) * k) * s), min(1, (a[2] + (b[2] - a[2]) * k) * s), min(1, (a[3] + (b[3] - a[3]) * k) * s)
				c[1]:SetTexCoord(0, 1, 0.01, 0.49)
				c[1]:SetVertexColor(r, g, bl, 1)
				c[2]:SetTexture(file)
				c[2]:SetTexCoord((i - 1) / CELLS, i / CELLS, 0.01, 0.49)
				c[2]:SetVertexColor(r, g, bl, power)
				c[3]:SetTexture(file)
				c[3]:SetTexCoord((i - 1) / CELLS, i / CELLS, 0.51, 0.99)
				c.a = power * (dim and 0.15 or 0.92)
				c[3]:SetVertexColor(col[4][1] / 255, col[4][2] / 255, col[4][3] / 255, c.a)
			end
		end
		local at = ns.MAPPLATE[shape]
		plates[1]:ClearAllPoints() plates[2]:ClearAllPoints()
		plates[1]:SetPoint("CENTER", 0, at[1]) plates[2]:SetPoint("CENTER", 0, -at[2])
		plates[1]:SetText(on and (at60 and PLATE[get("map", "top60", "zone")] or "135k / 217k") or "")
		plates[2]:SetText(on and (at60 and PLATE[get("map", "bottom60", "coords")] or "rested 41k") or "")
		-- Tabs, at the left as in the game
		local list = {}
		for i, k in ipairs(TABS) do
			local show = on and get("map", k[1], k[1] ~= "rep" and k[1] ~= "zone") and not (k[1] == "exp" and at60)
			tabs[i]:SetShown(show and true or false)
			if show then list[#list + 1] = tabs[i] end
			if k[1] == "clock" then tabs[i].text:SetText(get("map", "clock24", true) and "21:37" or "9:37") end
		end
		local own = get("map", "tabSize", 100) / 100
		local n, fit = #list, min(1, 4.4 / max(1, #list))
		local s = own * fit
		for i, t in ipairs(list) do
			t:SetScale(s)
			t:SetWidth(128 / fit)
			t.art:SetWidth(144 / fit)
			t:ClearAllPoints()
			t:SetPoint("CENTER", m, "CENTER", (-268.5 + 64 * own + get("map", "tabX", 0)) / s, (((n + 1) / 2 - i) * 44 * s + get("map", "tabY", 0)) / s)
		end
		extras[1]:SetShown(not get("eumap", "hideGameTime", false))
		extras[2]:SetShown(not get("eumap", "hideTrackingButton", false))
		extras[3]:SetShown(get("icon", "show", true))
		for _, b in ipairs(extras) do b.socket:SetShown(shape ~= 1) end
	end
	function m.Tick(now)
		if not get("map", "animate", true) then return end
		for i, c in ipairs(ring) do
			if c[1]:IsShown() then c[3]:SetAlpha(c.a * (0.72 + 0.28 * sin(now * 1.5 - i / CELLS * 22))) end
		end
	end
	return m
end

-- The party on a map: `marks` around the middle of `host`, u: size of one unit.
function ns.MarksArt(host, key)
	local a = Frame(host, 1, 1, 4)
	a:SetPoint("CENTER", host)
	local PEOPLE = { { "Zuggo", 0.78, 0.61, 0.43, -52, 40 }, { "Mirella", 1, 1, 1, 62, -28 }, { "Fenwick", 1, 0.96, 0.41, -118, -64, true } }
	local dots = {}
	for i, p in ipairs(PEOPLE) do
		local d = Frame(a, 1, 1, i)
		d.point = Picture(d, "BACKGROUND", ELLES .. "mark_ptr.tga")
		d.core, d.rim = d:CreateTexture(nil, "ARTWORK", nil, 0), d:CreateTexture(nil, "ARTWORK", nil, 1)
		d.point:SetPoint("CENTER") d.core:SetPoint("CENTER") d.rim:SetPoint("CENTER")
		d.name = LabelText(d, 13, p[1])
		d.name:SetTextColor(p[2], p[3], p[4])
		dots[i] = d
	end
	local me = Frame(a, 1, 1, 5)
	me.t = me:CreateTexture(nil, "ARTWORK")
	me.t:SetPoint("CENTER")
	me:SetPoint("CENTER")
	me.plain = Picture(me, "ARTWORK", ELLES .. "mark_a1_5.tga")
	me.plain:SetPoint("CENTER") me.plain:SetSize(20, 20) me.plain:SetAlpha(0.7)
	function a.Refresh(radius, k)
		k = k or 1
		local paint = ns.TINT[get("marks", "paint", 0)]
		local size, dot = get("marks", key, 90) / 100 * k, get("marks", "dot", 1)
		for i, p in ipairs(PEOPLE) do
			local d = dots[i]
			local s = 27 * size * (p[7] and 0.72 or 1)
			local x, y = p[5] * k, p[6] * k
			if p[7] then
				local far = math.sqrt(x * x + y * y)
				x, y = x * radius * 0.92 / far, y * radius * 0.92 / far
				d.point:SetSize(s * 1.79, s * 1.79)
				d.point:SetVertexColor(p[2], p[3], p[4])
				d.point:SetRotation(math.atan2(-x, y))
			end
			d.point:SetShown(p[7] or false)
			d:SetPoint("CENTER", a, "CENTER", x, y)
			d.core:SetTexture(ELLES .. "mark_d" .. dot .. "_c.tga", nil, nil, "TRILINEAR")
			d.rim:SetTexture(ELLES .. "mark_d" .. dot .. "_r.tga", nil, nil, "TRILINEAR")
			d.core:SetSize(s, s) d.rim:SetSize(s, s)
			local c = paint or { p[2], p[3], p[4] }
			d.core:SetVertexColor(c[1], c[2], c[3])
			d.point:SetVertexColor(c[1], c[2], c[3])
			d.name:SetTextColor(c[1], c[2], c[3])
			local tall = max(6, 13 * get("marks", "nameSize", 100) / 100)
			if d.tall ~= tall then d.tall = tall if not d.name:SetFont(LABEL, tall, "OUTLINE") then d.name:SetFont(FACE.game, tall, "OUTLINE") end end
			d.name:SetShown(get("marks", "names", true) and key == "size")
			d.name:ClearAllPoints()
			if p[7] then d.name:SetPoint("BOTTOM", d, "CENTER", 0, s * 0.5 + 1) else d.name:SetPoint("TOP", d, "CENTER", 0, -s * 0.5 - 1) end
			d:SetShown(get("marks", "dots", true) and (not p[7] or get("marks", "edge", true)))
		end
		local own = get("marks", "arrow", true)
		me.t:SetTexture(ELLES .. "mark_a" .. get("marks", "shape", 5) .. "_" .. get("marks", "tint", 3) .. ".tga", nil, nil, "TRILINEAR")
		local mine = 36 * get("marks", key == "size" and "arrowSize" or "arrowWorld", 90) / 100 * k
		me.t:SetSize(mine, mine)
		me.t:SetRotation(-0.5)
		me.t:SetShown(own)
		me.plain:SetShown(not own)
	end
	return a
end

function ns.GuideArt(parent)
	local g = Frame(parent, 110, 130)
	g.dial, g.core, g.rim = Picture(g, "BACKGROUND", ELLES .. "mark_dial.tga"), g:CreateTexture(nil, "ARTWORK", nil, 0), g:CreateTexture(nil, "ARTWORK", nil, 1)
	for _, t in ipairs({ g.dial, g.core, g.rim }) do t:SetSize(96, 96) t:SetPoint("TOP") end
	g.far, g.name = LabelText(g, 17, "112 m"), LabelText(g, 14, "Fenwick")
	g.far:SetPoint("BOTTOM", 0, 16)
	g.name:SetPoint("BOTTOM", 0, 0)
	g.name:SetTextColor(1, 0.96, 0.41)
	function g.Refresh()
		local style = get("marks", "style", 1)
		g.core:SetTexture(ELLES .. "mark_g" .. style .. "_c.tga", nil, nil, "TRILINEAR")
		g.rim:SetTexture(ELLES .. "mark_g" .. style .. "_r.tga", nil, nil, "TRILINEAR")
		g.core:SetVertexColor(1, 0.96, 0.41)
		g.dial:SetShown(style == 2)
		g:SetShown(get("marks", "guide", true))
		g:SetAlpha(get("marks", "guideAlpha", 100) / 100)
		g.far:SetShown(get("marks", "meters", true))
		g.name:SetShown(get("marks", "guideName", true))
	end
	function g.Tick(now) local a = 0.7 + sin(now * 0.7) * 0.5 g.core:SetRotation(a) g.rim:SetRotation(a) end
	return g
end

-- One unit frame: two bars, the design's rim, and a round portrait beside it.
function ns.UnitArt(parent, area, w, h, side, name, r, g, b, life, power)
	local f = Frame(parent, w, h)
	Fill(f, "BACKGROUND", 0.06, 0.05, 0.045, 0.95):SetAllPoints()
	local split = power and 0.7 or 1
	local hp = Fill(f, "BORDER", r, g, b, 1)
	hp:SetPoint("TOPLEFT") hp:SetSize(w * life, h * split)
	local lit = Fill(f, "BORDER", 1, 1, 1, 0.12, 1)
	lit:SetPoint("TOPLEFT") lit:SetSize(w * life, h * split * 0.4)
	if power then
		local mp = Fill(f, "BORDER", 0.12, 0.36, 0.86, 1)
		mp:SetPoint("BOTTOMLEFT") mp:SetSize(w * power, h * (1 - split))
	end
	local label = LabelText(f, max(10, min(15, h * 0.3)), name)
	label:SetPoint("CENTER", 0, h * (1 - split) / 2)
	local over = Frame(f, w, h, 2)
	over:SetPoint("CENTER")
	local rim = over:CreateTexture(nil, "ARTWORK")
	local kind = w / h > 3.3 and "c" or "a"
	local rx, ry = 45 / 306, 45 / 158
	if kind == "c" then rx, ry = 14 / 315, 14 / 63 end
	rim:SetPoint("TOPLEFT", -rx * w, ry * h)
	rim:SetPoint("BOTTOMRIGHT", rx * w, -ry * h)
	if side == "right" then rim:SetTexCoord(1, 0, 0, 1) end
	local ring
	if side then
		local size = h * 1.42
		local p = Frame(f, size, size, 4)
		p:SetPoint("CENTER", f, side == "left" and "LEFT" or "RIGHT", side == "left" and -size * 0.36 or size * 0.36, 0)
		local disk = Picture(p, "BACKGROUND", MEDIA .. "round")
		disk:SetAllPoints() disk:SetVertexColor(r * 0.35, g * 0.35, b * 0.35)
		local face = Picture(p, "ARTWORK", MEDIA .. "round")
		face:SetSize(size * 0.38, size * 0.38) face:SetPoint("CENTER", 0, size * 0.13) face:SetVertexColor(r, g, b)
		local body = Picture(p, "ARTWORK", MEDIA .. "round")
		body:SetTexCoord(0, 1, 0, 0.5)
		body:SetSize(size * 0.66, size * 0.3) body:SetPoint("CENTER", 0, -size * 0.2) body:SetVertexColor(r * 0.8, g * 0.8, b * 0.8)
		ring = p:CreateTexture(nil, "OVERLAY")
		ring:SetSize(size * 124 / 80 * 1.02, size * 124 / 80 * 1.02)
		ring:SetPoint("CENTER")
		if side == "right" then ring:SetTexCoord(1, 0, 0, 1) end
	end
	function f.Refresh()
		local style = get("frames", area, 2)
		rim:SetTexture(ELLES .. "s" .. style .. "_" .. kind .. ".tga", nil, nil, "TRILINEAR")
		if ring then ring:SetTexture(ELLES .. "s" .. style .. "_ring.tga", nil, nil, "TRILINEAR") end
	end
	return f
end

-- A small game window with the edges you pull.
local function EdgesArt(f, w, h)
	local lines, over = {}, Frame(f, w, h, 6)
	over:SetAllPoints(f)
	for i = 1, 8 do lines[i] = over:CreateTexture(nil, "OVERLAY", nil, i > 4 and 0 or 1) end
	return function(on)
		local c = get("win", "edgeColor", "gold")
		c = c == "gold" and { 1, 0.89, 0.63 } or ns.ACCENT[c]
		local a, width, grab = get("win", "edgeAlpha", 0.45), get("win", "edgeWidth", 1), get("win", "grab", 8)
		if get("win", "lock", false) then a, grab = 0, 0 end
		for i, side in ipairs({ "TOP", "BOTTOM", "LEFT", "RIGHT" }) do
			for j = 0, 1 do
				local t = lines[i + j * 4]
				local size = j == 0 and width or grab
				t:SetColorTexture(c[1], c[2], c[3], 1)
				t:SetAlpha(j == 0 and (on and a or 0) or 0.13)
				t:ClearAllPoints()
				if i <= 2 then
					t:SetPoint(j == 0 and side .. "LEFT" or "LEFT", over, side .. "LEFT") t:SetPoint(j == 0 and side .. "RIGHT" or "RIGHT", over, side .. "RIGHT")
					t:SetHeight(max(0.01, size))
				else
					t:SetPoint(j == 0 and "TOP" .. side or "TOP", over, "TOP" .. side) t:SetPoint(j == 0 and "BOTTOM" .. side or "BOTTOM", over, "BOTTOM" .. side)
					t:SetWidth(max(0.01, size))
				end
				t:SetShown(size > 0)
			end
		end
	end
end

local function WindowArt(parent, w, h, title)
	local f = Frame(parent, w, h)
	Fill(f, "BACKGROUND", 0.07, 0.06, 0.055, 0.97):SetAllPoints()
	local top = Fill(f, "BORDER", 0.2, 0.15, 0.1, 1)
	top:SetPoint("TOPLEFT") top:SetPoint("TOPRIGHT") top:SetHeight(18)
	Border(f)(({ 0.5, 0.37, 0.22 }), 1)
	f.title = Text(f, 11, title, 1, 0.85, 0.4)
	f.title:SetPoint("TOP", 0, -4)
	for i = 0, 3 do
		for j = 0, 1 do
			local s = Fill(f, "BORDER", 0.16, 0.13, 0.11, 1)
			s:SetSize(15, 15)
			s:SetPoint(j == 0 and "TOPLEFT" or "TOPRIGHT", j == 0 and 8 or -8, -26 - i * 19)
		end
	end
	return f
end

-- An item window in the chosen stone and metal.
function ns.ItemArt(parent, lines, w)
	local f = Frame(parent, w, 24 + #lines * 17)
	local plain = Fill(f, "BACKGROUND", 0.04, 0.04, 0.05, 0.93)
	plain:SetAllPoints()
	local art = ns.Dress(f, 0.34, "chat", ns.HasSource("tip") and ns.SOURCES.tip.get("metal") and ns.Win().db.look or ns.LOOK)
	for i, l in ipairs(lines) do
		local t = Text(f, i == 1 and 15 or 12, l[1], l[2], l[3], l[4])
		t:SetPoint("TOPLEFT", 14, -12 - (i - 1) * 17 - (i > 1 and 3 or 0))
	end
	function f.Refresh()
		local on = get("win", "tipArt", true)
		plain:SetShown(not on)
		art.SetShown(on)
		if ns.HasSource("tip") then art.Look(ns.Win().db.look) end
	end
	return f
end
local ITEM = { { "Netherwind Crown", 0.64, 0.21, 0.93 }, { "Head                           Cloth", 1, 1, 1 }, { "107 Armor", 1, 1, 1 }, { "+17 Stamina", 1, 1, 1 },
	{ "+26 Intellect", 1, 1, 1 }, { "+7 Spirit", 1, 1, 1 }, { "Equip: +32 spell damage", 0.1, 1, 0.1 } }
local WORN = { { "Arcanist Crown", 0.64, 0.21, 0.93 }, { "Currently equipped", 0.6, 0.6, 0.6 }, { "83 Armor", 1, 1, 1 }, { "+16 Stamina", 1, 1, 1 },
	{ "+27 Intellect", 1, 1, 1 }, { "Equip: +20 spell damage", 0.1, 1, 0.1 } }
ns.ITEMLINES, ns.WORNLINES = ITEM, WORN

---------------------------------------------------------------
-- One for each page
---------------------------------------------------------------
local SHOW = {}

function SHOW.home(f)
	Scene(f, 0.8)
	local map = ns.MapArt(f)
	map:SetScale(0.38)
	map:SetPoint("CENTER", f, "RIGHT", -128 / 0.38, 0)
	local marks = ns.MarksArt(map, "size")
	local win = WindowArt(f, 150, 122, "Character")
	win:SetPoint("LEFT", 40, 18)
	local edges = EdgesArt(win, 150, 122)
	local bar = Frame(f, 150, 34)
	bar:SetPoint("TOP", win, "BOTTOM", 0, -8)
	local dress = ns.Dress(bar, 0.2, nil, ns.MenuDB())
	for i, v in ipairs({ 0.62, 0.9 }) do
		local t = Fill(bar, "ARTWORK", 0.03, 0.03, 0.03, 1)
		t:SetSize(110, 4) t:SetPoint("TOP", 0, -10 - (i - 1) * 11)
		local dot = Picture(bar, "OVERLAY", MEDIA .. "round")
		dot:SetSize(9, 9) dot:SetPoint("CENTER", t, "LEFT", 110 * v, 0)
		bar[i] = dot
	end
	local item = ns.ItemArt(f, ITEM, 226)
	item:SetPoint("CENTER", -80, 8)
	function f.Refresh()
		map.Refresh() marks.Refresh(map.radius) item.Refresh()
		edges(get("win", "edge", false))
		bar:SetShown(get("win", "bar", true))
		dress.Look(ns.MenuDB())
		local a = ns.ACCENT[ns.MenuDB().accent]
		bar[1]:SetVertexColor(a[1], a[2], a[3]) bar[2]:SetVertexColor(a[1], a[2], a[3])
	end
	f.Tick = map.Tick
end

function SHOW.menu(f)
	Scene(f, 0.75)
	local small = Frame(f, 300, 164)
	small:SetPoint("CENTER", -110, 0)
	local dress = ns.Dress(small, 0.4, nil, ns.MenuDB())
	local title = Text(small, 16, "BukLasu")
	title:SetPoint("TOPLEFT", 24, -20)
	local rows = {}
	for i = 1, 4 do
		local r = Fill(small, "BORDER", 0, 0, 0, 0.4)
		r:SetSize(160, 20) r:SetPoint("TOPRIGHT", -22, -46 - (i - 1) * 25)
		local side = Fill(small, "BORDER", 0, 0, 0, 0.4)
		side:SetSize(84, 20) side:SetPoint("TOPLEFT", 22, -46 - (i - 1) * 25)
		local dot = Picture(small, "ARTWORK", MEDIA .. "round")
		dot:SetSize(11, 11) dot:SetPoint("RIGHT", r, -6 - (i == 3 and 18 or 0), 0)
		rows[i] = dot
	end
	local mark = Fill(small, "ARTWORK", 1, 1, 1, 1)
	mark:SetSize(3, 20) mark:SetPoint("TOPLEFT", 22, -46)
	local map = ns.MapArt(f)
	map:SetScale(0.38)
	map:SetPoint("CENTER", f, "RIGHT", -130 / 0.38, 0)
	function f.Refresh()
		dress.Look(ns.MenuDB())
		small:SetScale(0.8 + 0.3 * (ns.MenuDB().scale - 0.6))
		local a = ns.ACCENT[ns.MenuDB().accent]
		title:SetTextColor(a[1], a[2], a[3])
		for _, d in ipairs(rows) do d:SetVertexColor(a[1], a[2], a[3]) end
		mark:SetColorTexture(a[1], a[2], a[3], 1)
		map.Refresh()
	end
	f.Tick = map.Tick
end

function SHOW.window(f)
	Scene(f, 0.7)
	local win = WindowArt(f, 210, 128, "Character")
	win:SetPoint("CENTER", -170, 4)
	local edges = EdgesArt(win, 210, 128)
	local percent = Text(win, 15, "", 1, 0.85, 0.35)
	percent:SetPoint("BOTTOM", 0, 10)
	-- The corner, four times larger
	local zoom = Frame(f, 170, 150)
	zoom:SetPoint("CENTER", 190, 8)
	zoom:SetClipsChildren(true)
	Fill(zoom, "BACKGROUND", 0, 0, 0, 0.45):SetAllPoints()
	Border(zoom)({ 0.6, 0.45, 0.28 }, 1)
	local near = WindowArt(zoom, 210, 128, "")
	near:SetScale(3)
	near:SetPoint("TOPRIGHT", zoom, "RIGHT", -10, 12)
	local big = EdgesArt(near, 210, 128)
	local text = Text(f, 11, "The edge from close up", 0.85, 0.8, 0.7)
	text:SetPoint("TOP", zoom, "BOTTOM", 0, -5)
	local lock = Text(f, 13, "Locked: nothing moves", 1, 0.5, 0.4)
	lock:SetPoint("TOP", win, "BOTTOM", 0, -6)
	function f.Refresh()
		win:SetScale(0.55 + 0.42 * get("win", "size", 1))
		win:ClearAllPoints()
		win:SetPoint("CENTER", f, "CENTER", -170 / win:GetScale(), 4)
		edges(true) big(true)
		percent:SetText(get("win", "percent", true) and ("%d%%"):format(get("win", "size", 1) * 100 + 0.5) or "")
		lock:SetShown(get("win", "lock", false))
	end
end

-- The screen in small: every known window can be grabbed and put somewhere else.
function SHOW.screen(f)
	Fill(f, "BACKGROUND", 0.03, 0.028, 0.026, 0.9):SetAllPoints()
	local screen = Frame(f, 10, 10)
	screen:SetPoint("CENTER")
	Scene(screen, 0.6)
	Border(screen)({ 0.5, 0.38, 0.24 }, 1)
	local boxes = {}
	local x = { src = "one", key = "x", t = "slider", min = 0, max = 100, step = 1, mul = 1 }
	local y = { src = "one", key = "y", t = "slider", min = 0, max = 100, step = 1, mul = 1 }
	for i, w in ipairs(ns.WINDOW_LIST) do
		local b = CreateFrame("Button", nil, screen)
		b:SetSize(10, 10)
		b.back = Fill(b, "BACKGROUND", 0.08, 0.07, 0.06, 0.92)
		b.back:SetAllPoints()
		b.edge = Border(b)
		b.text = Text(b, 11, w[2]:gsub(" %(.%)", ""))
		b.text:SetPoint("CENTER")
		b:SetScript("OnMouseDown", function()
			ns.ui.window = w[1]
			ns.MenuChanged()
			local cx, cy = GetCursorPosition()
			local s = screen:GetEffectiveScale()
			local px, py = ns.SOURCES.one.get("x"), ns.SOURCES.one.get("y")
			b:SetScript("OnUpdate", function()
				local nx, ny = GetCursorPosition()
				if not IsMouseButtonDown("LeftButton") then
					b:SetScript("OnUpdate", nil)
					if b.nx then ns.Set(x, b.nx) ns.Set(y, b.ny) b.nx = nil end
					return
				end
				if b.nx or math.abs(nx - cx) + math.abs(ny - cy) > 4 then
					b.nx = max(0, min(100, px + (nx - cx) / s / screen:GetWidth() * 100))
					b.ny = max(0, min(100, py + (ny - cy) / s / screen:GetHeight() * 100))
					b:ClearAllPoints()
					b:SetPoint("CENTER", screen, "BOTTOMLEFT", b.nx / 100 * screen:GetWidth(), b.ny / 100 * screen:GetHeight())
				end
			end)
		end)
		boxes[i] = b
	end
	local help = Text(f, 11, "Grab a window and drag it", 0.75, 0.72, 0.66)
	help:SetPoint("BOTTOMLEFT", 12, 9)
	function f.Refresh()
		local win = ns.Win()
		if not win then return end
		local k = min((W - 24) / UIParent:GetWidth(), (H - 16) / UIParent:GetHeight())
		screen:SetSize(UIParent:GetWidth() * k, UIParent:GetHeight() * k)
		help:SetShown(screen:GetWidth() < W - 340)
		local a = ns.ACCENT[ns.MenuDB().accent]
		for i, w in ipairs(ns.WINDOW_LIST) do
			local b, name = boxes[i], w[1]
			local picked = name == ns.ui.window
			local real = _G[name]
			local show = picked or win.db.windows[name] ~= nil or (real and real.IsShown and real:IsShown())
			b:SetShown(show and true or false)
			if show and not b.nx then
				local px, py, sw, sh = win.WhereIs(name, w[3], w[4])
				b:SetSize(sw * screen:GetWidth(), sh * screen:GetHeight())
				b:ClearAllPoints()
				b:SetPoint("CENTER", screen, "BOTTOMLEFT", px / 100 * screen:GetWidth(), py / 100 * screen:GetHeight())
				b:SetAlpha(win.db.windows[name] and win.db.windows[name].alpha or 1)
			end
			b:SetFrameLevel(screen:GetFrameLevel() + (picked and 30 or i))
			b.edge(picked and a or { 0.5, 0.4, 0.28 }, picked and 1 or 0.7)
			b.text:SetWidth(max(20, b:GetWidth() - 6))
			b.text:SetJustifyH("CENTER")
			if picked then b.text:SetTextColor(a[1], a[2], a[3]) else b.text:SetTextColor(0.7, 0.67, 0.62) end
		end
	end
end

function SHOW.item(f)
	Scene(f, 0.75)
	local one, two = ns.ItemArt(f, ITEM, 226), ns.ItemArt(f, WORN, 206)
	local link = ns.ItemArt(f, ITEM, 226)
	Caption(f, "Compared", 150)
	Caption(f, "Under the mouse", 400)
	Caption(f, "Opened from chat", 660)
	local function put(t, x, scale)
		t:SetScale(scale)
		t:ClearAllPoints()
		t:SetPoint("CENTER", f, "LEFT", x / scale, 8 / scale)
		t.Refresh()
	end
	function f.Refresh()
		local tip = get("win", "tip", 0.7)
		put(one, 400, tip * 1.05) put(two, 150, tip * get("win", "cmp", 1) * 1.05) put(link, 660, get("link", "scale", 0.7) * 1.05)
		link:SetAlpha(get("link", "alpha", 1))
	end
end

function SHOW.text(f)
	Scene(f, 0.5)
	local box = Frame(f, 470, 176)
	box:SetPoint("LEFT", 20, 0)
	Fill(box, "BACKGROUND", 0.05, 0.045, 0.04, 0.9):SetAllPoints()
	Border(box)({ 0.5, 0.37, 0.22 }, 1)
	local paper = Frame(f, 284, 176)
	paper:SetPoint("RIGHT", -20, 0)
	Fill(paper, "BACKGROUND", 0.76, 0.64, 0.44, 1):SetAllPoints()
	Border(paper)({ 0.4, 0.28, 0.16 }, 1)
	local list = {
		{ box, 16, "Shadow Bolt Volley", 1, 0.82, 0, 16, -14 }, { box, 12, "Rank 6     380 Mana     3 sec cast", 1, 1, 1, 16, -48 },
		{ box, 12, "Level 60 Undead Mage, Orgrimmar", 1, 0.82, 0, 16, -76 }, { box, 10, "Requires Level 58. Item Level 64.", 0.6, 0.6, 0.6, 16, -104 },
		{ box, 14, "12 450 / 18 900", 0.2, 1, 0.3, 16, -130 },
		{ paper, 17, "The Lost Caravan", 0.2, 0.12, 0.04, 14, -12, true }, { paper, 12, "Bring ten Silithid Shells to Rexxar at the edge of the Barrens, and hurry.", 0.16, 0.1, 0.05, 14, -48, true },
	}
	for i, l in ipairs(list) do
		l.t = Text(l[1], l[2], l[3], l[4], l[5], l[6])
		l.t:SetPoint("TOPLEFT", l[7], l[8])
		if l[9] then l.t:SetWidth(256) l.t:SetShadowOffset(0, 0) end
	end
	function f.Refresh()
		local face, line, size = FACE[get("win", "face", "game")], get("win", "line", "none"), get("win", "font", 1)
		for _, l in ipairs(list) do
			local out = l[9] and "" or line == "thick" and "THICKOUTLINE" or line == "thin" and "OUTLINE" or ""
			l.t:SetFont(face, l[2] * size * (l[9] and get("win", "quest", 1) or 1), out)
		end
	end
end

-- The screen in small, with everything that can be moved on it. A click goes to the real thing.
function SHOW.spots(f)
	Fill(f, "BACKGROUND", 0.03, 0.028, 0.026, 0.9):SetAllPoints()
	local screen = CreateFrame("Button", nil, f)
	screen:SetPoint("CENTER")
	Scene(screen, 0.6)
	Border(screen)({ 0.5, 0.38, 0.24 }, 1)
	screen:SetScript("OnClick", function() ns.StartMoving() end)
	local help = Text(f, 11, "Click the picture to move", 0.75, 0.72, 0.66)
	help:SetPoint("BOTTOMLEFT", 12, 9)
	local boxes = {}
	function f.Refresh()
		local win = ns.Win()
		if not win then return end
		local k = min((W - 24) / UIParent:GetWidth(), (H - 16) / UIParent:GetHeight())
		screen:SetSize(UIParent:GetWidth() * k, UIParent:GetHeight() * k)
		help:SetShown(screen:GetWidth() < W - 340)
		local a = ns.ACCENT[ns.MenuDB().accent]
		for i, s in ipairs(win.SPOTS) do
			local b = boxes[i]
			if not b then
				b = Frame(screen, 10, 10, i)
				Fill(b, "BACKGROUND", 0.08, 0.07, 0.06, 0.8):SetAllPoints()
				b.edge, b.text = Border(b), Text(b, 9, s.label)
				b.text:SetPoint("CENTER")
				boxes[i] = b
			end
			local x, y, w, h = win.SpotPlace(s.id)
			local scale, hide = win.GetSpot(s.id, "scale") or 1, win.GetSpot(s.id, "hide")
			b:SetSize(w * scale * k, max(9, h * scale * k))
			b:ClearAllPoints()
			b:SetPoint(s.point, screen, "BOTTOMLEFT", x * k, y * k)
			b.edge(win.GetSpot(s.id, "pos") and a or { 0.5, 0.4, 0.28 }, 0.9)
			b:SetAlpha(hide and 0.3 or 1)
		end
	end
end

function SHOW.frames(f)
	Scene(f, 0.7)
	local all = {}
	local function add(x, y, ...) local u = ns.UnitArt(f, ...) u:SetPoint("CENTER", f, "LEFT", x, y) all[#all + 1] = u end
	add(160, 42, "player", 150, 58, "left", "Taxiportal", 0.16, 0.55, 0.68, 0.86, 0.72)
	add(388, 42, "target", 150, 58, "right", "Ragnaros", 0.62, 0.14, 0.1, 0.64, 0.4)
	for i, p in ipairs({ { "Zuggo", 0.55, 0.42, 0.3, 0.9 }, { "Mirella", 0.75, 0.75, 0.75, 0.55 }, { "Fenwick", 0.7, 0.65, 0.25, 1 } }) do
		add(110 + (i - 1) * 168, -54, "party", 138, 34, nil, p[1], p[2], p[3], p[4], p[5])
	end
	for i = 0, 8 do
		local c = ({ { 0.55, 0.42, 0.3 }, { 0.16, 0.55, 0.68 }, { 0.4, 0.5, 0.2 } })[i % 3 + 1]
		add(590 + (i % 3) * 78, 58 - floor(i / 3) * 52, "raid", 62, 36, nil, ({ "Orga", "Lyn", "Tarv", "Bex", "Ulma", "Dorn", "Vess", "Kai", "Ruk" })[i + 1], c[1], c[2], c[3], 1 - (i % 4) * 0.17)
	end
	Caption(f, "Raid", 668)
	function f.Refresh() for _, u in ipairs(all) do u.Refresh() end end
end

function SHOW.map(f)
	Scene(f, 0.6)
	local low, top = ns.MapArt(f), ns.MapArt(f)
	Caption(f, "While leveling", 215)
	Caption(f, "At level 60", 610)
	function f.Refresh()
		local s = 0.4 * (0.5 + get("map", "size", 100) / 200)
		for i, m in ipairs({ low, top }) do
			m:SetScale(s)
			m:ClearAllPoints()
			m:SetPoint("CENTER", f, "LEFT", (i == 1 and 215 or 610) / s, 5 / s)
			m.Refresh(i == 2)
		end
	end
	f.Tick = function(now) low.Tick(now) top.Tick(now) end
end

function SHOW.marks(f)
	Scene(f, 0.6)
	local small, big = Frame(f, 230, 230), Frame(f, 270, 172)
	small:SetPoint("LEFT", 40, 0)
	local land = Picture(small, "BACKGROUND", MEDIA .. "groundr.png")
	land:SetAllPoints() land:SetVertexColor(0.75, 0.75, 0.75)
	big:SetPoint("CENTER", 50, 8)
	local field = Picture(big, "BACKGROUND", MEDIA .. "ground.png")
	field:SetTexCoord(0, 1, 0.18, 0.82) field:SetAllPoints() field:SetVertexColor(0.85, 0.85, 0.85)
	Border(big, 2)({ 0.3, 0.2, 0.1 }, 1)
	local a, b, guide = ns.MarksArt(small, "size"), ns.MarksArt(big, "world"), ns.GuideArt(f)
	Caption(f, "Big map", 457)
	function f.Refresh()
		a.Refresh(100, 0.75) b.Refresh(92, 0.72) guide.Refresh()
		local s = get("marks", "guideSize", 80) / 100
		s = min(s, 1.45)
		guide:SetScale(s)
		guide:ClearAllPoints()
		guide:SetPoint("CENTER", f, "RIGHT", -110 / s, 0)
	end
	f.Tick = guide.Tick
end

-- The player's own action bar in small; the ends are Blizzard's gryphons.
function SHOW.bars(f)
	Scene(f, 0.6)
	local function slot(i) return GetActionTexture and GetActionTexture(i) end
	local list = {}
	for i = 1, 8 do
		local b = Frame(f, 52, 52)
		b:SetPoint("CENTER", (i - 4.5) * 58, -14)
		local icon = b:CreateTexture(nil, "ARTWORK")
		icon:SetTexture(slot(i) or "Interface\\Icons\\INV_Misc_QuestionMark")
		icon:SetTexCoord(0.07, 0.93, 0.07, 0.93)
		icon:SetPoint("TOPLEFT", 3, -3) icon:SetPoint("BOTTOMRIGHT", -3, 3)
		b.edge = Border(b, 3)
		list[i] = b
	end
	local caps = {}
	for i, side in ipairs({ "Left", "Right" }) do
		local c = Frame(f, 128, 116, 5)
		c:SetPoint("CENTER", i == 1 and -286 or 286, 4)
		c.t = c:CreateTexture(nil, "ARTWORK")
		c.t:SetAllPoints()
		c.t:SetAtlas("UI-HUD-ActionBar-Gryphon-" .. side)
		c.eye = c:CreateTexture(nil, "OVERLAY")
		c.eye:SetTexture(ELLES .. "cap_eyes64.png")
		c.eye:SetSize(10, 10)
		c.eye:SetPoint("CENTER", c, "TOPLEFT", (i == 1 and 0.854 or 0.121) * 128, -0.196 * 116)
		caps[i] = c
	end
	local lock = Text(f, 12, "", 0.85, 0.8, 0.7)
	lock:SetPoint("BOTTOMRIGHT", -14, 10)
	function f.Refresh()
		local m, c = ns.BARMETAL[get("bars", "border", 1)], ns.BARMETAL[get("bars", "caps", 1)]
		for _, b in ipairs(list) do b.edge(m, 1) end
		local eyes, plain = get("bars", "eyes", 3), get("bars", "caps", 1) == 4
		for i, k in ipairs(caps) do
			k.t:SetDesaturated(not plain)
			if plain then k.t:SetVertexColor(1, 1, 1) else k.t:SetVertexColor(c[1], c[2], c[3]) end
			local l, r = (eyes - 1) / 8, eyes / 8
			if i == 2 then l, r = r, l end
			k.eye:SetTexCoord(l, r, 0, 1)
			k.eye:SetShown(eyes ~= 6)
		end
		lock:SetText(get("bars", "tail", true) and "A click on the right tail locks and unlocks the bars" or "")
	end
end

function SHOW.chars(f)
	Scene(f, 0.55)
	local cards = {}
	for i = 1, 2 do
		local c = Frame(f, 280, 116)
		c:SetPoint("CENTER", i == 1 and -190 or 190, 0)
		c.art = ns.Dress(c, 0.34, nil, ns.MenuDB())
		c.head, c.name, c.about = Text(c, 12, i == 1 and "Main character" or "This character", 0.75, 0.72, 0.66), Text(c, 20), Text(c, 12)
		c.head:SetPoint("TOPLEFT", 24, -24) c.name:SetPoint("TOPLEFT", 24, -44) c.about:SetPoint("TOPLEFT", 24, -76)
		cards[i] = c
	end
	local arrow = Text(f, 30, ">")
	arrow:SetPoint("CENTER")
	function f.Refresh()
		local main, a = ns.db.main, ns.ACCENT[ns.MenuDB().accent]
		local same = ns.IsMain()
		cards[1].name:SetText(main and main.name or "Nobody yet")
		cards[1].about:SetText("New characters start like this one")
		cards[2].name:SetText(UnitName("player"))
		cards[2].about:SetText(same and "This is the main one" or "Has its own copy, changes stay here")
		for _, c in ipairs(cards) do c.name:SetTextColor(a[1], a[2], a[3]) c.art.Look(ns.MenuDB()) end
		arrow:SetTextColor(a[1], a[2], a[3])
	end
end

---------------------------------------------------------------
local views, shown = {}, nil
function ns.ShowPreview(id, host)
	if shown then shown:Hide() end
	shown = views[id]
	if not shown then
		shown = Frame(host, W, H)
		shown:SetPoint("TOPLEFT")
		SHOW[id](shown)
		views[id] = shown
		if shown.Tick then
			local wait, f = 0, shown
			f:SetScript("OnUpdate", function(_, dt)
				wait = wait + dt
				if wait > 0.05 then wait = 0 f.Tick(GetTime()) end
			end)
		end
	end
	shown:Show()
end
function ns.RefreshPreview() if shown then shown.Refresh() end end
