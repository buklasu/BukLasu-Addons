-- BukLasu's look, the same art as in his PortalShop: grey stone in a bronze frame with riveted corners.
local addon, ns = ...

local M = "Interface\\AddOns\\" .. addon .. "\\media\\"
local GOLD = { 1, 0.82, 0.12 }
ns.GOLD = GOLD

local CORNERS = {
	{ "TOPLEFT", -1, 1, 1, 0, 0, 1 }, { "TOPRIGHT", 1, 1, 0, 1, 0, 1 },
	{ "BOTTOMLEFT", -1, -1, 1, 0, 1, 0 }, { "BOTTOMRIGHT", 1, -1, 0, 1, 1, 0 },
}

local function hidden(v) return issecretvalue and issecretvalue(v) end

-- most: how large the bronze may get. Small windows get finer metal.
-- Returns the pieces, so the look can be switched on and off.
function ns.Dress(frame, most)
	local art = { on = true }
	-- Just above the plain fill other addons put on tooltips.
	local back = frame:CreateTexture(nil, "BACKGROUND", nil, -7)
	back:SetTexture(M .. "stone")
	back:SetAllPoints()
	local shade = frame:CreateTexture(nil, "BACKGROUND", nil, -6)
	shade:SetTexture(M .. "shade")
	shade:SetAllPoints()

	local rim = CreateFrame("Frame", nil, frame)
	rim.ignoreInLayout = true
	rim:SetAllPoints()
	rim:EnableMouse(false)
	local function piece(file)
		local t = rim:CreateTexture(nil, "ARTWORK")
		t:SetTexture(M .. file)
		return t
	end
	local corners, bars = {}, {}
	for i, c in ipairs(CORNERS) do
		corners[i] = piece("rivet")
		corners[i]:SetTexCoord(c[4], c[5], c[6], c[7])
	end
	bars.TOP, bars.BOTTOM, bars.LEFT, bars.RIGHT = piece("bronzeh"), piece("bronzeh"), piece("bronzev"), piece("bronzev")
	bars.TOP:SetTexCoord(0, 1, 0, 1)
	bars.BOTTOM:SetTexCoord(0, 1, 1, 0)
	bars.LEFT:SetTexCoord(1, 0, 0, 1)
	bars.RIGHT:SetTexCoord(0, 1, 0, 1)

	local last
	local function fit()
		local w, h = frame:GetSize()
		if hidden(w) or hidden(h) or not w or w < 1 or h < 1 then return end
		local side = math.max(w, h)
		back:SetTexCoord(0, w / side, 0, h / side)
		rim:SetFrameLevel(math.min(frame:GetFrameLevel() + 30, 9000))
		local s = math.max(0.12, math.min(most, math.min(w, h) / 300))
		if last == s then return end
		last = s
		local out, inX, inY, bar = 45 * s, 71 * s, 75 * s, 48 * s
		for i, c in ipairs(CORNERS) do
			corners[i]:ClearAllPoints()
			corners[i]:SetSize(out + inX, out + inY)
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
	art.SetShown = function(on)
		art.on = on
		back:SetShown(on) shade:SetShown(on) rim:SetShown(on)
		art.Fit()
	end
	frame:HookScript("OnSizeChanged", art.Fit)
	frame:HookScript("OnShow", art.Fit)
	art.Fit()
	return art
end

-- A percent slider with a gold label. get() and set(v) work in whole percents.
function ns.PercentSlider(parent, text, x, y, labelWidth, width, lo, hi, get, set)
	local label = parent:CreateFontString(nil, "OVERLAY", "GameFontNormal")
	label:SetPoint("TOPLEFT", x, y)
	label:SetText(text)
	label:SetTextColor(GOLD[1], GOLD[2], GOLD[3])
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
	s:SetThumbTexture("Interface\\Buttons\\UI-SliderBar-Button-Horizontal")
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
