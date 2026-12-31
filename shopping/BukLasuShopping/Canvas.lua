-- Drawing a page again and again from the same pieces: everything used before is hidden first, then taken from the pile.
local _, ns = ...

function ns.Canvas(parent)
	local c, piles, used = {}, {}, {}
	local function Take(kind, make)
		piles[kind], used[kind] = piles[kind] or {}, (used[kind] or 0) + 1
		local o = piles[kind][used[kind]]
		if not o then o = make() piles[kind][used[kind]] = o end
		o:ClearAllPoints()
		o:Show()
		return o
	end
	function c.Clear()
		for kind, pile in pairs(piles) do for _, o in ipairs(pile) do o:Hide() end used[kind] = 0 end
	end
	-- english: the game's own font; otherwise the one that knows all Polish letters.
	function c.Text(text, x, y, size, w, r, g, b, english)
		local f = Take(english and "e" or "p", function() return english and ns.Text(parent, size) or ns.PolishText(parent, size, "") end)
		if english then f:SetFont(ns.Face or "Fonts\\FRIZQT__.TTF", size, "") else ns.Polish(f, size) end
		f:SetPoint("TOPLEFT", x, -y)
		f:SetWidth(w or 0)
		f:SetWordWrap(w and true or false)
		f:SetJustifyH("LEFT")
		f:SetText(text)
		f:SetTextColor(r or 0.95, g or 0.93, b or 0.88)
		f:SetAlpha(1)
		return f, w and f:GetStringHeight() or size
	end
	function c.Fill(x, y, w, h, r, g, b, a, level)
		local f = Take("f", function() return ns.Fill(parent, "BACKGROUND", 0, 0, 0, 1) end)
		f:SetPoint("TOPLEFT", x, -y)
		f:SetSize(w, h)
		f:SetDrawLayer("BACKGROUND", level or 0) -- what lies over what
		f:SetColorTexture(r or 0, g or 0, b or 0, a or 0.28)
		return f
	end
	-- An icon of a skill or a talent, with the game's own description on it.
	function c.Icon(id, x, y, size, state, corner)
		local f = Take("i", function()
			local n = ns.Icon(parent, size)
			n:EnableMouse(true)
			n.small = ns.Text(n, 12, nil, 1, 1, 1, "OUTLINE")
			n.small:SetPoint("BOTTOMRIGHT", -2, 2)
			n.glow = n:CreateTexture(nil, "OVERLAY")
			n.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
			n.glow:SetBlendMode("ADD")
			n.glow:SetPoint("CENTER")
			n:SetScript("OnEnter", function(self)
				if not self.id then return end
				GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
				GameTooltip:SetSpellByID(self.id)
				if self.why then GameTooltip:AddLine(self.why, 1, 0.82, 0.3, true) end
				GameTooltip:Show()
			end)
			n:SetScript("OnLeave", function() GameTooltip:Hide() end)
			return n
		end)
		f.id, f.why, f.live = id, nil, false
		f:SetPoint("TOPLEFT", x, -y)
		f:SetSize(size, size)
		f.glow:SetSize(size * 1.75, size * 1.75)
		f.glow:SetAlpha(0)
		f.tex:SetTexture(id and C_Spell.GetSpellTexture(id) or nil)
		f.tex:SetDesaturated(state == "later")
		f:SetAlpha(state == "later" and 0.72 or 1)
		f.color(state == "later" and { 0.4, 0.4, 0.4 } or ns.Metal(), 1)
		f.small:SetText(corner or "")
		return f
	end
	function c.Button(text, x, y, w, h, run, polish)
		local f = Take("b", function()
			local n = ns.Button(parent, "", w, function(self) self.run(self) end, 13, h)
			ns.Polish(n.text, 14)
			return n
		end)
		f.run = run
		f:SetSize(w, h)
		f:SetPoint("TOPLEFT", x, -y)
		f.text:SetText(text)
		return f
	end
	-- A breathing light on what matters now.
	function c.Pulse(page)
		local t = 0
		page:SetScript("OnUpdate", function(_, passed)
			t = t + passed
			for n = 1, used.i or 0 do local f = piles.i[n] f.glow:SetAlpha(f.live and 0.45 + 0.4 * math.sin(t * 3.2) or 0) end
		end)
	end
	function c.Title(text, y)
		local a, m = ns.Accent(), ns.Metal()
		c.Text(text, 4, y, 18, nil, a[1], a[2], a[3])
		c.Fill(0, y + 24, 700, 1, m[1], m[2], m[3], 0.8)
		return y + 32
	end
	return c
end

-- Who, which build and which level: the same three things on top of every page.
function ns.Header(page)
	page.who = ns.Button(page, "", 150, function(b) ns.Drop(b, ns.Characters()) end)
	page.who:SetPoint("TOPLEFT", 36, -80)
	page.build = ns.Button(page, "", 150, function(b) ns.Drop(b, ns.Builds()) end)
	page.build:SetPoint("LEFT", page.who, "RIGHT", 6, 0)
	ns.WhyTip(page.build)
	local down = ns.Button(page, "<", 24, function() ns.Step(-1) end)
	down:SetPoint("LEFT", page.build, "RIGHT", 12, 0)
	page.level = ns.Text(page, 14)
	page.level:SetPoint("LEFT", down, "RIGHT", 0, 0)
	page.level:SetWidth(116)
	page.level:SetJustifyH("CENTER")
	local up = ns.Button(page, ">", 24, function() ns.Step(1) end)
	up:SetPoint("LEFT", down, "RIGHT", 116, 0)
	return function()
		local char = ns.Who()
		page.who.text:SetText(ns.ClassColor(char.class, char.name))
		page.build.text:SetText(ns.Build(char).name)
		page.level:SetText(("Level %d%s"):format(ns.Level(char), (ns.ahead or 0) > 0 and "  |cff7fd4ff(plan)|r" or ""))
	end
end
