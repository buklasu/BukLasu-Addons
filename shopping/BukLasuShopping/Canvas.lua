-- Drawing a page again and again from the same pieces: everything used before is hidden first, then taken from the pile.
local _, ns = ...

function ns.Canvas(parent)
	local c, piles, used, texts = {}, {}, {}, {}
	local Check
	local function Take(kind, make)
		piles[kind], used[kind] = piles[kind] or {}, (used[kind] or 0) + 1
		local o = piles[kind][used[kind]]
		if not o then o = make() piles[kind][used[kind]] = o end
		o:ClearAllPoints()
		o:Show()
		return o
	end
	-- A moment after drawing: a text that has letters but no width was lost, and is written anew.
	local waiting
	function Check()
		if waiting then return end
		waiting = true
		C_Timer.After(0.2, function()
			waiting = nil
			for _, f in ipairs(texts) do
				if f:IsShown() and f.want and f.want ~= "" and (f:GetStringWidth() or 0) < 1 then
					f:SetText("")
					if f.english then f:SetFont(ns.Face, f.size, "") else ns.Polish(f, f.size) end
					f:SetText(f.want)
				end
			end
		end)
	end
	function c.Clear()
		for kind, pile in pairs(piles) do for _, o in ipairs(pile) do o:Hide() end used[kind] = 0 end
	end
	-- english: the game's own font; otherwise the one that knows all Polish letters.
	function c.Text(text, x, y, size, w, r, g, b, english)
		-- One pile for each size: a text keeps the font it was made with, as the game may lose the letters of one that changes.
		-- Those with many lines have a pile of their own too, so that none goes from one line to many and back.
		local f = Take((english and "e" or "p") .. size .. (w and "w" .. w or ""), function()
			local n = english and ns.Text(parent, size) or ns.PolishText(parent, size, "")
			n.size, n.english = size, english
			n:SetWidth(w or 0)
			n:SetWordWrap(w and true or false)
			texts[#texts + 1] = n
			return n
		end)
		f:SetPoint("TOPLEFT", x, -y)
		f:SetText(text)
		f.want = text
		Check()
		f:SetTextColor(r or 0.95, g or 0.93, b or 0.88)
		f:SetAlpha(1)
		return f, w and ns.Tall(f, size) or size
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
	page.who = ns.Button(page, "", 104, function(b) ns.Drop(b, ns.Characters()) end)
	page.who:SetPoint("TOPLEFT", 36, -80)
	page.race = ns.RaceButton(page, page.who)
	page.build = ns.Button(page, "", 130, function(b) ns.Drop(b, ns.Builds()) end)
	page.build:SetPoint("LEFT", page.race, "RIGHT", 6, 0)
	ns.WhyTip(page.build)
	local down = ns.Button(page, "<", 24, function() ns.Step(-1) end)
	down:SetPoint("LEFT", page.build, "RIGHT", 12, 0)
	page.level = ns.LevelButton(page)
	page.level:SetPoint("LEFT", down, "RIGHT", 4, 0)
	local up = ns.Button(page, ">", 24, function() ns.Step(1) end)
	up:SetPoint("LEFT", down, "RIGHT", 116, 0)
	return function()
		local char = ns.Who()
		page.who.text:SetText(ns.ClassColor(char.class, char.name))
		page.race.Tell(char)
		page.build.text:SetText(ns.BuildName(char))
		page.level.Tell(char)
	end
end
