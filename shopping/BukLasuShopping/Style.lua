-- BukLasu's look, the same art as in his PortalShop: stone in a metal frame with riveted corners.
-- This file is the same in BukLasu Windows and BukLasu Setup.
local addon, ns = ...

local M = "Interface\\AddOns\\" .. addon .. "\\media\\"
ns.GOLD = { 1, 0.82, 0.12 }

-- Bronze is painted art; the other metals are a grey one lit with a color.
ns.METAL = { bronze = false, gold = { 1, 0.82, 0.36 }, copper = { 1, 0.56, 0.36 }, silver = { 0.92, 0.95, 1 }, steel = { 0.5, 0.55, 0.62 },
	emerald = { 0.36, 0.86, 0.52 }, frost = { 0.5, 0.82, 1 }, blood = { 0.95, 0.26, 0.22 }, arcane = { 0.78, 0.5, 1 } }
ns.STONE = { grey = { 1, 1, 1 }, brown = { 1, 0.76, 0.54 }, blue = { 0.56, 0.72, 1 }, green = { 0.62, 0.92, 0.6 }, red = { 1, 0.5, 0.45 },
	purple = { 0.82, 0.62, 1 }, black = { 0.4, 0.4, 0.42 } }
ns.ACCENT = { gold = { 1, 0.82, 0.12 }, bronze = { 0.93, 0.66, 0.36 }, ice = { 0.5, 0.84, 1 }, green = { 0.5, 0.92, 0.45 },
	red = { 1, 0.42, 0.34 }, pink = { 1, 0.6, 0.82 }, white = { 0.96, 0.96, 0.96 } }
-- metalSize: thickness against the usual one. light: a second, shining layer of the stone.
ns.LOOK = { metal = "bronze", stone = "grey", rivets = true, light = 0.3, alpha = 1, metalSize = 1 }

local CORNERS = {
	{ "TOPLEFT", -1, 1, 1, 0, 0, 1 }, { "TOPRIGHT", 1, 1, 0, 1, 0, 1 },
	{ "BOTTOMLEFT", -1, -1, 1, 0, 1, 0 }, { "BOTTOMRIGHT", 1, -1, 0, 1, 1, 0 },
}

local function hidden(v) return issecretvalue and issecretvalue(v) end

-- most: how large the metal may get. Small windows get finer metal.
-- like: "chat" keeps the stone at its own size, without the dark edge, and hides the plain
-- fill other addons put on tooltips. look: see ns.LOOK; art.Look(look) changes it later.
function ns.Dress(frame, most, like, look)
	local art = { on = true, look = look or ns.LOOK }
	local chat = like == "chat"
	local back = frame:CreateTexture(nil, "BACKGROUND", nil, -7)
	back:SetTexture(M .. "stone")
	back:SetAllPoints()
	local light = frame:CreateTexture(nil, "BACKGROUND", nil, -6)
	light:SetTexture(M .. "stone")
	light:SetAllPoints()
	light:SetBlendMode("ADD")
	local shade = frame:CreateTexture(nil, "BACKGROUND", nil, -5)
	shade:SetTexture(M .. "shade")
	shade:SetAllPoints()
	shade:SetShown(not chat)
	-- The plain fill below would show through as black. It is made with the tooltip's first line-up.
	local plain
	local function clear()
		if not chat then return end
		if not plain then
			for _, t in ipairs({ frame:GetRegions() }) do
				if t ~= back and t:IsObjectType("Texture") then
					local layer, level = t:GetDrawLayer()
					if layer == "BACKGROUND" and level == -8 then plain = t end
				end
			end
		end
		if plain then plain:SetAlpha(art.on and 0 or 1) end
	end

	local rim = CreateFrame("Frame", nil, frame)
	rim.ignoreInLayout = true
	rim:SetAllPoints()
	rim:EnableMouse(false)
	local function piece() return rim:CreateTexture(nil, "ARTWORK") end
	local corners, bars = {}, { TOP = piece(), BOTTOM = piece(), LEFT = piece(), RIGHT = piece() }
	for i, c in ipairs(CORNERS) do
		corners[i] = piece()
		corners[i]:SetTexCoord(c[4], c[5], c[6], c[7])
	end
	bars.TOP:SetTexCoord(0, 1, 0, 1)
	bars.BOTTOM:SetTexCoord(0, 1, 1, 0)
	bars.LEFT:SetTexCoord(1, 0, 0, 1)
	bars.RIGHT:SetTexCoord(0, 1, 0, 1)

	local last
	local function fit()
		local w, h = frame:GetSize()
		if hidden(w) or hidden(h) or not w or w < 1 or h < 1 then return end
		local side = math.max(w, h)
		if chat then side = math.max(side, 540) end -- the stone's own size, as the chat shows it
		back:SetTexCoord(0, w / side, 0, h / side)
		light:SetTexCoord(0, w / side, 0, h / side)
		clear()
		rim:SetFrameLevel(math.min(frame:GetFrameLevel() + 30, 9000))
		local s = math.max(0.12, math.min(most, math.min(w, h) / 300)) * (art.look.metalSize or 1)
		if last == s then return end
		last = s
		local rivets = art.look.rivets ~= false
		local out, inX, inY, bar = 45 * s, rivets and 71 * s or 0, rivets and 75 * s or 0, 48 * s
		for i, c in ipairs(CORNERS) do
			corners[i]:SetShown(rivets)
			corners[i]:ClearAllPoints()
			corners[i]:SetSize(116 * s, 120 * s)
			corners[i]:SetPoint(c[1], c[2] * out, c[3] * out)
		end
		for name, t in pairs(bars) do
			t:ClearAllPoints()
			if name == "TOP" or name == "BOTTOM" then
				t:SetHeight(bar)
				t:SetPoint("LEFT", frame, name .. "LEFT", inX, 0)
				t:SetPoint("RIGHT", frame, name .. "RIGHT", -inX, 0)
			else
				t:SetWidth(bar)
				t:SetPoint("TOP", frame, "TOP" .. name, 0, -inY)
				t:SetPoint("BOTTOM", frame, "BOTTOM" .. name, 0, inY)
			end
		end
	end
	-- Tooltips over protected things may refuse to be measured; the last good fit stays.
	art.Fit = function() if art.on then pcall(fit) end end
	art.Look = function(new)
		art.look = new or art.look
		local l = art.look
		local metal, stone = ns.METAL[l.metal or "bronze"], ns.STONE[l.stone or "grey"] or ns.STONE.grey
		for i, t in ipairs(corners) do t:SetTexture(M .. (metal and "metalr" or "rivet")) end
		for name, t in pairs(bars) do
			local flat = name == "TOP" or name == "BOTTOM"
			t:SetTexture(M .. (metal and (flat and "metalh" or "metalv") or flat and "bronzeh" or "bronzev"))
		end
		local r, g, b = 1, 1, 1
		if metal then r, g, b = metal[1], metal[2], metal[3] end
		for _, t in ipairs(corners) do t:SetVertexColor(r, g, b) end
		for _, t in pairs(bars) do t:SetVertexColor(r, g, b) end
		back:SetVertexColor(stone[1], stone[2], stone[3], l.alpha or 1)
		light:SetVertexColor(stone[1], stone[2], stone[3], (l.light or 0.3) * (l.alpha or 1))
		last = nil
		art.Fit()
	end
	art.SetShown = function(on)
		art.on = on
		back:SetShown(on) light:SetShown(on) shade:SetShown(on and not chat) rim:SetShown(on)
		if not on then pcall(clear) end
		art.Fit()
	end
	frame:HookScript("OnSizeChanged", art.Fit)
	frame:HookScript("OnShow", art.Fit)
	art.Look()
	return art
end

-- A percent slider with a gold label. get() and set(v) work in whole percents.
function ns.PercentSlider(parent, text, x, y, labelWidth, width, lo, hi, get, set)
	local label = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	label:SetPoint("TOPLEFT", x, y)
	label:SetText(text)
	label:SetTextColor(ns.GOLD[1], ns.GOLD[2], ns.GOLD[3])
	local s = CreateFrame("Slider", nil, parent)
	s:SetOrientation("HORIZONTAL")
	s:SetPoint("TOPLEFT", x + labelWidth, y + 3)
	s:SetSize(width, 20)
	s:SetMinMaxValues(lo, hi)
	s:SetValueStep(5)
	s:SetObeyStepOnDrag(true)
	local edge = s:CreateTexture(nil, "BACKGROUND", nil, 0)
	edge:SetPoint("LEFT", -1, 0) edge:SetPoint("RIGHT", 1, 0) edge:SetHeight(8)
	edge:SetColorTexture(0.66, 0.47, 0.26, 1)
	local track = s:CreateTexture(nil, "BACKGROUND", nil, 1)
	track:SetPoint("LEFT") track:SetPoint("RIGHT") track:SetHeight(6)
	track:SetColorTexture(0.045, 0.043, 0.04, 1)
	s:SetThumbTexture(M .. "round")
	s:GetThumbTexture():SetSize(16, 16)
	s:GetThumbTexture():SetVertexColor(ns.GOLD[1], ns.GOLD[2], ns.GOLD[3])
	local value = parent:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
	value:SetPoint("LEFT", s, "RIGHT", 10, 0)
	local quiet
	s:SetScript("OnValueChanged", function(_, v)
		if quiet then return end
		v = math.floor(v / 5 + 0.5) * 5
		if math.abs(get() - v) > 0.5 then
			value:SetText(v .. "%")
			set(v)
		end
	end)
	function s.Refresh()
		quiet = true
		s:SetValue(get())
		quiet = false
		value:SetText(math.floor(get() + 0.5) .. "%")
	end
	return s
end
