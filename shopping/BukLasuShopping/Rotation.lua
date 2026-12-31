-- The rotation in pictures, and the same as a small bar on the screen.
local _, ns = ...
local Text, Fill = ns.Text, ns.Fill

local SIZE, STEP = 52, 116
local page, view, bar
local cards, titles, which = {}, {}, 1

local function Known(id)
	if C_SpellBook and C_SpellBook.IsSpellKnownOrInSpellBook then
		local ok, on = pcall(C_SpellBook.IsSpellKnownOrInSpellBook, id)
		if ok and not ns.Hidden(on) and on then return true end
	end
	-- Higher ranks have other numbers; by name the game answers only for spells you have.
	local name = C_Spell.GetSpellName(id)
	return name and C_Spell.GetSpellInfo(name) ~= nil or false
end

-- The steps that make sense for this character now.
local function Steps(group, char)
	local out, me = {}, char == ns.Me()
	for _, s in ipairs(group) do
		if type(s) == "table" then
			local ok = true
			if s.unless and me and Known(s.unless) then ok = false end
			if s.with and not (me and Known(s.with)) then ok = false end
			if ok then
				local have = not me and char.level >= (s.level or 1) or me and Known(s[1])
				out[#out + 1] = { id = s[1], text = s[2], level = s.level, have = have }
			end
		end
	end
	return out
end

local BARS = { { 1, "ACTIONBUTTON" }, { 25, "MULTIACTIONBAR3BUTTON" }, { 37, "MULTIACTIONBAR4BUTTON" }, { 49, "MULTIACTIONBAR2BUTTON" }, { 61, "MULTIACTIONBAR1BUTTON" } }
local function Key(id)
	if not C_ActionBar or not C_ActionBar.FindSpellActionButtons then return end
	local name = C_Spell.GetSpellName(id)
	local info = name and C_Spell.GetSpellInfo(name)
	local ok, slots = pcall(C_ActionBar.FindSpellActionButtons, info and info.spellID or id)
	for _, slot in ipairs(ok and type(slots) == "table" and slots or {}) do
		if ns.Hidden(slot) then return end
		for _, b in ipairs(BARS) do
			if slot >= b[1] and slot < b[1] + 12 then
				local key = GetBindingKey(b[2] .. (slot - b[1] + 1))
				if key then return GetBindingText and GetBindingText(key, "KEY_", true) or key end
			end
		end
	end
end

local function MakeCard(parent)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(STEP - 6, 118)
	f:EnableMouse(true)
	f.icon = ns.Icon(f, SIZE)
	f.icon:SetPoint("TOP", 0, 0)
	f.glow = f.icon:CreateTexture(nil, "OVERLAY")
	f.glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
	f.glow:SetBlendMode("ADD")
	f.glow:SetPoint("CENTER")
	f.glow:SetSize(SIZE * 1.75, SIZE * 1.75)
	f.glow:SetAlpha(0)
	f.num = Text(f.icon, 14, nil, nil, nil, nil, "OUTLINE")
	f.num:SetPoint("TOPLEFT", 4, -3)
	f.key = Text(f.icon, 13, nil, 1, 1, 1, "OUTLINE")
	f.key:SetPoint("BOTTOMRIGHT", -3, 3)
	f.arrow = Text(f, 20, ">")
	f.arrow:SetPoint("CENTER", f.icon, "RIGHT", 31, 0)
	f.name = Text(f, 11)
	f.name:SetPoint("TOP", f.icon, "BOTTOM", 0, -4)
	f.name:SetWidth(STEP - 2)
	f.name:SetJustifyH("CENTER")
	f.name:SetWordWrap(false)
	f.text = Text(f, 11, nil, 0.8, 0.78, 0.72)
	f.text:SetPoint("TOP", f.name, "BOTTOM", 0, -2)
	f.text:SetWidth(STEP - 8)
	f.text:SetJustifyH("CENTER")
	f.text:SetMaxLines(3)
	ns.Paint(function(a) f.arrow:SetTextColor(a[1], a[2], a[3]) f.num:SetTextColor(a[1], a[2], a[3]) end)
	f:SetScript("OnEnter", function(self)
		GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
		GameTooltip:SetSpellByID(self.id)
		GameTooltip:AddLine(self.about, 0.5, 0.9, 0.5, true)
		GameTooltip:Show()
	end)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return f
end

local function FillCard(f, s, i, loop, last)
	f.id, f.about, f.loop = s.id, s.text, loop
	f.icon.tex:SetTexture(C_Spell.GetSpellTexture(s.id) or 134400)
	f.icon.tex:SetDesaturated(not s.have)
	f.icon:SetAlpha(s.have and 1 or 0.6)
	f.icon.color(s.have and ns.Metal() or { 0.4, 0.4, 0.4 }, 1)
	f.num:SetText(loop and i or "")
	f.key:SetText(s.have and Key(s.id) or "")
	f.arrow:SetShown(loop and not last)
	f.name:SetText(C_Spell.GetSpellName(s.id) or "?")
	f.name:SetTextColor(s.have and 0.96 or 0.6, s.have and 0.93 or 0.58, s.have and 0.86 or 0.54)
	f.text:SetText(s.have and s.text or s.level and ("|cffffd100from level %d|r"):format(s.level) or "|cffffd100not learned yet|r")
	f:Show()
end

function ns.DrawRotation()
	local char = ns.Who()
	local data = ns.ROTATIONS[char.class]
	page.none:SetShown(not data)
	view:SetShown(data ~= nil)
	page.pin:SetShown(data ~= nil and ns.IsMe())
	page.pin.Set(ns.db.bar)
	page.who:SetText(ns.ClassColor(char.class, char.name) .. (data and "   leveling as " .. data.build or ""))
	for i, b in ipairs(page.kinds) do
		b:SetShown(data and data[i] and true or false)
		if data and data[i] then b.text:SetText(data[i][1]) end
	end
	if not data then return end
	if not data[which] then which = 1 end
	for i, b in ipairs(page.kinds) do b.Set(i == which) end
	local n, used, y = 0, 0, 0
	for g = 2, #data[which] do
		local group = data[which][g]
		local steps = Steps(group, char)
		if #steps > 0 then
			used = used + 1
			local t = titles[used] or Text(view.page, 15)
			titles[used] = t
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", 4, -y)
			t:SetText(group[1] .. (group.loop and "   |cffb8b2a4from left to right, then again|r" or ""))
			local a = ns.Accent()
			t:SetTextColor(a[1], a[2], a[3])
			t:Show()
			y = y + 26
			for i, s in ipairs(steps) do
				n = n + 1
				cards[n] = cards[n] or MakeCard(view.page)
				cards[n]:ClearAllPoints()
				cards[n]:SetPoint("TOPLEFT", (i - 1) % 6 * STEP, -y - math.floor((i - 1) / 6) * 122)
				FillCard(cards[n], s, i, group.loop, i == #steps)
			end
			y = y + math.ceil(#steps / 6) * 122 + 8
		end
	end
	for i = n + 1, #cards do cards[i]:Hide() end
	for i = used + 1, #titles do titles[i]:Hide() end
	view.Fit(y)
end

function ns.RefreshRotation()
	if page and page:IsVisible() then ns.DrawRotation() end
	if bar and bar:IsShown() then ns.ShowBar(true) end
end

function ns.MakeRotation(parent, inner)
	page = parent
	page.who = Text(page, 15)
	page.who:SetPoint("TOPLEFT", 38, -86)
	page.kinds = {}
	for i = 1, 3 do
		local b = ns.Button(page, "", 130, function() which = i ns.DrawRotation() if ns.db.bar then ns.ShowBar(true) end end)
		b:SetPoint("TOPLEFT", 36 + (i - 1) * 136, -114)
		page.kinds[i] = b
	end
	page.pin = ns.Button(page, "Show on the screen", 160, function() ns.db.bar = not ns.db.bar ns.ShowBar(ns.db.bar) ns.DrawRotation() end)
	page.pin:SetPoint("TOPRIGHT", -44, -114)
	ns.Tip(page.pin, "Show on the screen", "The repeating part as a small bar. Shift and drag moves it.")
	page.none = Text(page, 14, "The rotation of this class is not written down yet.")
	page.none:SetPoint("CENTER")
	view = ns.Scroll(page, inner)
	view:SetPoint("TOPLEFT", 40, -154)
	view:SetPoint("BOTTOMRIGHT", -780 + 40 + inner, 30)
	-- A light goes over the repeating steps in their order.
	local at, wait = 0, 0
	page:SetScript("OnUpdate", function(_, passed)
		wait = wait + passed
		local loop = {}
		for _, c in ipairs(cards) do if c:IsShown() and c.loop and c.icon:GetAlpha() == 1 then loop[#loop + 1] = c end end
		if #loop == 0 then return end
		if wait > 0.9 then wait = 0 at = at + 1 end
		for i, c in ipairs(loop) do c.glow:SetAlpha(i == at % #loop + 1 and math.sin(math.min(1, wait / 0.9) * math.pi) * 0.9 or 0) end
	end)
end

---------------------------------------------------------------
-- The bar on the screen. It only shows the order; it presses nothing.
---------------------------------------------------------------
function ns.ShowBar(on)
	local data = ns.Me() and ns.ROTATIONS[ns.Me().class]
	if not on or not data then if bar then bar:Hide() end return end
	if not bar then
		bar = CreateFrame("Frame", "BukLasuShoppingBar", UIParent)
		bar:SetFrameStrata("MEDIUM")
		bar:SetMovable(true)
		bar:SetClampedToScreen(true)
		bar:RegisterForDrag("LeftButton")
		bar.icons = {}
		local at = ns.db.barAt
		if at then bar:SetPoint("CENTER", UIParent, "CENTER", at[1], at[2]) else bar:SetPoint("CENTER", 0, -170) end
		bar:SetScript("OnDragStart", bar.StartMoving)
		bar:SetScript("OnDragStop", function()
			bar:StopMovingOrSizing()
			local x, y = bar:GetCenter()
			local px, py = UIParent:GetCenter()
			ns.db.barAt = { x - px, y - py }
			bar:ClearAllPoints()
			bar:SetPoint("CENTER", UIParent, "CENTER", x - px, y - py)
		end)
		bar:RegisterEvent("MODIFIER_STATE_CHANGED")
		bar:SetScript("OnEvent", function() bar:EnableMouse(IsShiftKeyDown()) end) -- otherwise clicks go through it
		bar:EnableMouse(false)
	end
	local kind = data[which] or data[1]
	local steps = {}
	for g = 2, #kind do if kind[g].loop then steps = Steps(kind[g], ns.Me()) end end
	local n = 0
	for _, s in ipairs(steps) do
		if s.have then
			n = n + 1
			local f = bar.icons[n]
			if not f then
				f = ns.Icon(bar, 36)
				f:SetPoint("LEFT", (n - 1) * 50, 0)
				f.arrow = Text(f, 15, ">")
				f.arrow:SetPoint("LEFT", f, "RIGHT", 3, 0)
				f.key = Text(f, 12, nil, 1, 1, 1, "OUTLINE")
				f.key:SetPoint("BOTTOMRIGHT", -2, 2)
				bar.icons[n] = f
			end
			f.tex:SetTexture(C_Spell.GetSpellTexture(s.id) or 134400)
			f.color(ns.Metal(), 1)
			local a = ns.Accent()
			f.arrow:SetTextColor(a[1], a[2], a[3])
			f.arrow:Show()
			f.key:SetText(Key(s.id) or "")
			f:Show()
		end
	end
	for i = n + 1, #bar.icons do bar.icons[i]:Hide() end
	if n > 0 then bar.icons[n].arrow:Hide() end
	bar:SetSize(math.max(36, n * 50 - 14), 36)
	bar:SetShown(n > 0)
end
