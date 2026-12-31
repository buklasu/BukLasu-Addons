-- The rotation in pictures, and the same as a small bar on the screen.
local _, ns = ...
local Text, Fill = ns.Text, ns.Fill

local SIZE, INNER = 52, 700
local page, view, bar
local cards, rows, titles, which = {}, {}, {}, 1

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
				local have = char.look or not me and char.level >= (s.level or 1) or me and Known(s[1])
				if s.talent and not me and not char.look then have = false end
				out[#out + 1] = { id = s[1], when = s[2], what = s[3], level = s.level, talent = s.talent, have = have }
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

-- The rotation of the chosen build; a build without one shows the leveling one of its class.
local function Data(char)
	local class = ns.ROTATIONS[char.class]
	if not class then return end
	local id = ns.Build(char).id
	return class[id] or class[class.first], class[id] and id or class.first
end

local function BuildName(char, id)
	for _, b in ipairs(ns.CLASSES[char.class].builds) do if b.id == id then return b.name end end
end

-- How to read the row of icons, in words that fit the build.
local function Hint(char, id)
	local role
	for _, b in ipairs(ns.CLASSES[char.class].builds) do if b.id == id then role = b.role end end
	if role == "heal" then return "patrz od lewej: pierwsze, co teraz pasuje" end
	if role == "spell" then return "zawsze pierwsza gotowa od lewej" end
	if char.class == "HUNTER" then return "zawsze pierwsza gotowa od lewej, między nimi strzelasz" end
	return "zawsze pierwsza gotowa od lewej, między nimi bijesz bronią"
end

local function SpellTip(self)
	GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
	GameTooltip:SetSpellByID(self.id)
	GameTooltip:Show()
end

-- One big icon of the row at the top of a part.
local function MakeCard(parent)
	local f = CreateFrame("Frame", nil, parent)
	f:SetSize(SIZE, SIZE)
	f:EnableMouse(true)
	f.icon = ns.Icon(f, SIZE)
	f.icon:SetPoint("CENTER")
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
	f.arrow:SetPoint("LEFT", f, "RIGHT", 9, 0)
	ns.Paint(function(a) f.arrow:SetTextColor(a[1], a[2], a[3]) f.num:SetTextColor(a[1], a[2], a[3]) end)
	f:SetScript("OnEnter", SpellTip)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return f
end

-- One skill told in words: when to press it and what it does.
local function MakeRow(parent)
	local f = CreateFrame("Frame", nil, parent)
	f:EnableMouse(true)
	local back = Fill(f, "BACKGROUND", 0, 0, 0, 0.28)
	back:SetPoint("TOPLEFT", 0, -1)
	back:SetPoint("BOTTOMRIGHT", 0, 1)
	f.icon = ns.Icon(f, 42)
	f.icon:SetPoint("TOPLEFT", 10, -9)
	f.key = Text(f.icon, 12, nil, 1, 1, 1, "OUTLINE")
	f.key:SetPoint("BOTTOMRIGHT", -2, 2)
	f.name = Text(f, 14)
	f.name:SetPoint("TOPLEFT", 64, -8)
	f.state = ns.PolishText(f, 12, "", 1, 0.82, 0.12)
	f.state:SetPoint("TOPRIGHT", -12, -9)
	f.when = ns.PolishText(f, 13, "", 1, 0.82, 0.3)
	f.when:SetPoint("TOPLEFT", 64, -27)
	f.what = ns.PolishText(f, 13, "", 0.86, 0.84, 0.78)
	f:SetScript("OnEnter", SpellTip)
	f:SetScript("OnLeave", function() GameTooltip:Hide() end)
	return f
end

local function Later(s) return s.talent and "z drzewka talentów" or s.level and ("od poziomu %d"):format(s.level) or "jeszcze się nie nauczyłeś" end

local function Paint(f, s)
	f.id = s.id
	f.icon.tex:SetTexture(C_Spell.GetSpellTexture(s.id) or 134400)
	f.icon.tex:SetDesaturated(not s.have)
	f.icon:SetAlpha(s.have and 1 or 0.55)
	f.icon.color(s.have and ns.Metal() or { 0.4, 0.4, 0.4 }, 1)
	f.key:SetText(s.have and Key(s.id) or "")
end

function ns.DrawRotation()
	local char = ns.Who()
	local data, id = Data(char)
	page.none:SetShown(not data)
	view:SetShown(data ~= nil)
	page.pin:SetShown(data ~= nil and ns.IsMe())
	page.pin.Set(ns.db.bar)
	page.who.text:SetText(ns.ClassColor(char.class, char.name))
	page.build.text:SetText(ns.Build(char).name)
	page.other:SetText(data and id ~= ns.Build(char).id and ("Ten build nie ma jeszcze rotacji, widzisz: %s"):format(BuildName(char, id) or id) or "")
	for i, b in ipairs(page.kinds) do
		b:SetShown(data and data[i] and true or false)
		if data and data[i] then b.text:SetText(data[i][1]) end
	end
	if not data then return end
	if not data[which] then which = 1 end
	for i, b in ipairs(page.kinds) do b.Set(i == which) end
	local n, r, used, y = 0, 0, 0, 0
	local a = ns.Accent()
	for g = 2, #data[which] do
		local group = data[which][g]
		local steps = Steps(group, char)
		if #steps > 0 then
			used = used + 1
			local t = titles[used] or ns.PolishText(view.page, 17)
			titles[used] = t
			t:ClearAllPoints()
			t:SetPoint("TOPLEFT", 4, -y)
			t:SetText(group[1] .. (group.loop and "   |cffb8b2a4" .. Hint(char, id) .. "|r" or ""))
			t:SetTextColor(a[1], a[2], a[3])
			t:Show()
			y = y + 26
			if group.loop then
				for i, s in ipairs(steps) do
					n = n + 1
					local c = cards[n] or MakeCard(view.page)
					cards[n] = c
					c:ClearAllPoints()
					c:SetPoint("TOPLEFT", 10 + (i - 1) * 86, -y - 6)
					Paint(c, s)
					c.live = s.have
					c.num:SetText(i)
					c.arrow:SetShown(i < #steps)
					c:Show()
				end
				y = y + SIZE + 20
			end
			for i, s in ipairs(steps) do
				r = r + 1
				local f = rows[r] or MakeRow(view.page)
				rows[r] = f
				Paint(f, s)
				local on = s.have and 1 or 0.6
				f.name:SetText((group.loop and i .. ". " or "") .. (C_Spell.GetSpellName(s.id) or "?"))
				f.name:SetAlpha(on) f.when:SetAlpha(on) f.what:SetAlpha(on)
				f.state:SetText(s.have and not (char.look and (s.level or s.talent)) and "" or Later(s))
				f.when:SetWidth(INNER - 80)
				f.what:SetWidth(INNER - 80)
				f.when:SetText(s.when)
				f.what:SetText(s.what)
				local h = f.when:GetStringHeight()
				f.what:ClearAllPoints()
				f.what:SetPoint("TOPLEFT", 64, -29 - h)
				local tall = math.max(62, 29 + h + f.what:GetStringHeight() + 9)
				f:SetSize(INNER, tall)
				f:ClearAllPoints()
				f:SetPoint("TOPLEFT", 0, -y)
				f:Show()
				y = y + tall + 2
			end
			y = y + 14
		end
	end
	for i = n + 1, #cards do cards[i]:Hide() end
	for i = r + 1, #rows do rows[i]:Hide() end
	for i = used + 1, #titles do titles[i]:Hide() end
	view.Fit(y)
end

function ns.RefreshRotation()
	if page and page:IsVisible() then ns.DrawRotation() end
	if bar and bar:IsShown() then ns.ShowBar(true) end
end

function ns.MakeRotation(parent, inner)
	page, INNER = parent, inner
	page.who = ns.Button(page, "", 150, function(b) ns.Drop(b, ns.Characters()) end)
	page.who:SetPoint("TOPLEFT", 36, -80)
	page.build = ns.Button(page, "", 150, function(b) ns.Drop(b, ns.Builds()) end)
	page.build:SetPoint("LEFT", page.who, "RIGHT", 6, 0)
	ns.WhyTip(page.build)
	page.other = ns.PolishText(page, 13, "", 1, 0.6, 0.35)
	page.other:SetPoint("LEFT", page.build, "RIGHT", 12, 0)
	page.kinds = {}
	for i = 1, 3 do
		local b = ns.Button(page, "", 150, function() which = i view.bar:SetValue(0) ns.DrawRotation() if ns.db.bar then ns.ShowBar(true) end end)
		ns.Polish(b.text, 15)
		b:SetPoint("TOPLEFT", 36 + (i - 1) * 156, -114)
		page.kinds[i] = b
	end
	page.pin = ns.Button(page, "Pokaż na ekranie", 160, function() ns.db.bar = not ns.db.bar ns.ShowBar(ns.db.bar) ns.DrawRotation() end)
	ns.Polish(page.pin.text, 15)
	page.pin:SetPoint("TOPRIGHT", -44, -114)
	page.none = ns.PolishText(page, 15, "Ta klasa nie ma jeszcze opisanej rotacji.")
	page.none:SetPoint("CENTER")
	view = ns.Scroll(page, inner)
	view:SetPoint("TOPLEFT", 36, -154)
	view:SetPoint("BOTTOMRIGHT", -780 + 36 + inner, 30)
	-- A light goes over the skills in their order.
	local at, wait = 0, 0
	page:SetScript("OnUpdate", function(_, passed)
		wait = wait + passed
		local loop = {}
		for _, c in ipairs(cards) do if c:IsShown() and c.live then loop[#loop + 1] = c else c.glow:SetAlpha(0) end end
		if #loop == 0 then return end
		if wait > 0.9 then wait = 0 at = at + 1 end
		for i, c in ipairs(loop) do c.glow:SetAlpha(i == at % #loop + 1 and math.sin(math.min(1, wait / 0.9) * math.pi) * 0.9 or 0) end
	end)
end

---------------------------------------------------------------
-- The bar on the screen. It only shows the order; it presses nothing.
---------------------------------------------------------------
function ns.ShowBar(on)
	local data = ns.Me() and Data(ns.Me())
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
