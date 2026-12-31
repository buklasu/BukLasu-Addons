-- The skills this build really uses, and one button that puts the missing ones in empty places on the bars.
-- What already lies on them is never moved or replaced; you arrange it yourself afterwards.
-- On the Deck only places that a button of the pad fires are used, as ConsolePort has them at that moment.
local _, ns = ...

local page, view, draw, head

-- The game moved these; the old names go away one day.
local HasAction = C_ActionBar and C_ActionBar.HasAction or HasAction
local GetActionText = C_ActionBar and C_ActionBar.GetActionText or GetActionText
local GetBonusBarOffset = C_ActionBar and C_ActionBar.GetBonusBarOffset or GetBonusBarOffset

local GROUPS = {
	main = { { 1, 7, "Walka" }, { 8, 9, "Zatrzymanie wroga" }, { 10, 12, "Ratunek i reszta" } },
	two = { { 1, 12, "Rzadsze i mocne rzeczy" } },
	side = { { 1, 12, "Wzmocnienia przed walką" } },
	cat = { { 1, 12, "Jako kot" } }, bear = { { 1, 12, "Jako miś" } }, stealth = { { 1, 12, "W ukryciu" } },
	battle = { { 1, 12, "Battle Stance" } }, defensive = { { 1, 12, "Defensive Stance" } }, berserker = { { 1, 12, "Berserker Stance" } },
}
-- The page the game turns the main bar to in a form or a stance.
local FORM = { cat = 1, stealth = 1, battle = 1, defensive = 2, bear = 3, berserker = 3 }
-- The usual bars of the game, in the order in which they are filled, and the names of their keys.
local KEYBOARD = { { 1, "ACTIONBUTTON" }, { 61, "MULTIACTIONBAR1BUTTON" }, { 49, "MULTIACTIONBAR2BUTTON" }, { 25, "MULTIACTIONBAR3BUTTON" }, { 37, "MULTIACTIONBAR4BUTTON" } }

-- The skill as you know it now, in your highest rank.
local function Mine(id)
	local name = C_Spell.GetSpellName(id)
	local info = name and C_Spell.GetSpellInfo(name)
	return info and info.spellID, name
end

local function Form() return GetBonusBarOffset and GetBonusBarOffset() or 0 end

-- In the hand of a pad? Then its buttons count, otherwise the keyboard's bars.
function ns.OnPad()
	return ConsolePort and ConsolePort.GetCurrentBindings and C_GamePad and C_GamePad.IsEnabled and C_GamePad.IsEnabled() and true or false
end

-- Every place that can be pressed now: { slot, how to press it }, the easiest first.
local ORDER = { PAD3 = 1, PAD4 = 2, PAD2 = 3, PAD1 = 4, PADRTRIGGER = 5, PADLTRIGGER = 6, PADRSHOULDER = 7, PADLSHOULDER = 8, PADDLEFT = 9, PADDUP = 10, PADDRIGHT = 11, PADDDOWN = 12 }
local KEPT = { ["SHIFT-PAD2"] = true } -- L1 + B is his "clear target" macro on other characters, so it is filled last
local function Places()
	local out, seen = {}, {}
	if ns.OnPad() then
		pcall(function()
			local db = ConsolePort:GetData()
			for button, set in pairs(ConsolePort:GetCurrentBindings()) do
				for mod, binding in pairs(set) do
					local slot = db.Actionbar.Binding[binding]
					slot = slot and (db.Actionbar.GetTransposedSlot and db.Actionbar:GetTransposedSlot(slot) or slot)
					if slot and not seen[slot] then
						seen[slot] = true
						local _, mods = mod:gsub("%-", "")
						local ok, look = pcall(ConsolePort.GetFormattedButtonCombination, ConsolePort, button, mod)
						out[#out + 1] = { slot = slot, look = ok and look or nil, rank = (KEPT[mod .. button] and 900 or mods * 100) + (ORDER[button] or 50) }
					end
				end
			end
		end)
		table.sort(out, function(a, b) if a.rank ~= b.rank then return a.rank < b.rank end return a.slot < b.slot end)
	else
		local form = Form()
		for n, bar in ipairs(KEYBOARD) do
			for i = 1, 12 do
				local key = GetBindingKey(bar[2] .. i)
				-- A bar without any key is maybe not even on the screen, so only the first three are filled then.
				if key or n <= 3 then
					out[#out + 1] = { slot = n == 1 and form > 0 and 72 + (form - 1) * 12 + i or bar[1] + i - 1, look = key and (GetBindingText and GetBindingText(key, "KEY_", true) or key) or nil }
				end
			end
		end
	end
	return out
end

-- [name of the skill] = how it is pressed. A macro counts for every skill it names.
local function Pressed(places)
	local on, macros = {}, {}
	for _, p in ipairs(places) do
		if HasAction and HasAction(p.slot) then
			local kind, id, sub = GetActionInfo(p.slot)
			if kind == "macro" and sub == "spell" and id and not ns.Hidden(id) then -- the game tells what the macro casts now
				local name = C_Spell.GetSpellName(id)
				if name and not on[name] then on[name] = p.look or true end
			end
			if kind == "spell" and id and not ns.Hidden(id) then
				local name = C_Spell.GetSpellName(id)
				if name and not on[name] then on[name] = p.look or true end
			elseif kind == "macro" and GetMacroBody and GetActionText then
				local name = GetActionText(p.slot)
				local body = name and not ns.Hidden(name) and GetMacroBody(name)
				if body then macros[#macros + 1] = { body, p.look or true } end
			end
		end
	end
	return on, macros
end
local function Where(name, on, macros)
	if on[name] then return on[name] end
	for _, m in ipairs(macros) do if m[1]:find(name, 1, true) then return m[2] end end
end

-- The key or button that fires a skill now, for the pictures of the rotation.
local cache, cacheAt
function ns.KeyOf(id)
	if not HasAction then return end
	if not cache or GetTime() - cacheAt > 1 then cache, cacheAt = { Pressed(Places()) }, GetTime() end
	local at = Where(C_Spell.GetSpellName(id) or "?", cache[1], cache[2])
	return type(at) == "string" and at or nil
end

-- Which bars of the plan count now: in a form its own one instead of the main one.
local function Active(guide, bar)
	local form, own = Form(), false
	for _, b in ipairs(guide.bars) do if FORM[b[1]] and FORM[b[1]] == form then own = true end end
	if FORM[bar[1]] then return FORM[bar[1]] == form end
	return bar[1] ~= "main" or not own
end

-- Skills you know, that this build uses, and that no button fires.
function ns.NotOnBars(char)
	local out, guide = {}, ns.Guide(char)
	if char ~= ns.Me() or not HasAction or not guide then return out end
	local on, macros = Pressed(Places())
	local seen = {}
	for _, bar in ipairs(guide.bars) do
		if Active(guide, bar) then
			for i = 2, #bar do
				local id, name
				if bar[i] ~= 0 then id, name = Mine(bar[i]) end
				if id and not seen[name] and not Where(name, on, macros) then seen[name] = true out[#out + 1] = id end
			end
		end
	end
	for _, s in ipairs(ns.RaceSkills(char)) do
		if s.bar then
			local id, name = Mine(s.id)
			if id and not seen[name] and not Where(name, on, macros) then seen[name] = true out[#out + 1] = id end
		end
	end
	return out
end

function ns.FillBars(char)
	if char ~= ns.Me() then return end
	if InCombatLockdown() then ns.Say("wait until combat ends") return end
	if GetCursorInfo() then ns.Say("put down what you are holding first") return end
	local list, free, put = ns.NotOnBars(char), {}, {}
	for _, p in ipairs(Places()) do if not HasAction(p.slot) then free[#free + 1] = p.slot end end
	local n, at = 0, 1
	for _, id in ipairs(list) do
		if not free[at] then break end
		if pcall(C_Spell.PickupSpell, id) and GetCursorInfo() then
			PlaceAction(free[at])
			put[free[at]] = id
			n, at = n + 1, at + 1
		end
		ClearCursor()
	end
	if n > 0 then char.barsPut = put end
	ns.Say(n == 0 and #list == 0 and "every skill of this build is already on your bars" or ("%d skills put in empty places%s"):format(n, n < #list and (", %d did not fit: make some room and click again"):format(#list - n) or ""))
	ns.Changed()
end

-- Takes away only what the button has put there, if it still lies in the same place.
function ns.UndoBars(char)
	if char ~= ns.Me() or not char.barsPut then return end
	if InCombatLockdown() then ns.Say("wait until combat ends") return end
	for slot, id in pairs(char.barsPut) do
		if HasAction(slot) then
			local kind, now = GetActionInfo(slot)
			if kind == "spell" and C_Spell.GetSpellName(now) == C_Spell.GetSpellName(id) then PickupAction(slot) ClearCursor() end
		end
	end
	char.barsPut = nil
	ns.Say("what the button had put on your bars is off again")
	ns.Changed()
end

function ns.DrawBars()
	head()
	draw.Clear()
	local char, a = ns.Who(), ns.Accent()
	local guide, me = ns.Guide(char), char == ns.Me() and (ns.ahead or 0) == 0
	if not guide then view.Fit(1) return end
	local y = 0
	local on, macros, lack = {}, {}, {}
	if me and HasAction then
		on, macros = Pressed(Places())
		for _, id in ipairs(ns.NotOnBars(char)) do lack[C_Spell.GetSpellName(id) or 0] = true end
		local n = #ns.NotOnBars(char)
		draw.Fill(0, 0, 700, 84, 0, 0, 0, 0.34)
		draw.Fill(0, 0, 4, 84, n > 0 and a[1] or 0.4, n > 0 and a[2] or 0.85, n > 0 and a[3] or 0.4, 1, 1)
		draw.Text(n > 0 and ("Brakuje na paskach: %d"):format(n) or "Masz na paskach wszystko, czego używa ten spec", 18, 12, 19, nil, n > 0 and a[1] or 0.5, n > 0 and a[2] or 0.88, n > 0 and a[3] or 0.5)
		draw.Text((ns.OnPad() and "Grasz na padzie: patrzę tylko na miejsca, które odpala jakiś przycisk." or "Patrzę na paski klawiatury.") .. " Nic nie przesuwam i nie zamieniam.", 18, 40, 14, 420, 0.8, 0.78, 0.72)
		if n > 0 then draw.Button("Wrzuć w wolne miejsca", 480, 10, 208, 32, function() ns.FillBars(char) end) end
		if char.barsPut then draw.Button("Zabierz to, co wrzucił", 480, 48, 208, 26, function() ns.UndoBars(char) end) end
		y = 98
	else
		local _, tall = draw.Text("Tych umiejętności używa ten spec. Gdy grasz tą postacią, jeden przycisk wrzuci brakujące w wolne miejsca na paskach.", 4, 0, 15, 690)
		y = tall + 14
	end
	local level, when = ns.Level(char), {}
	for _, p in ipairs(ns.Road(char) or {}) do when[p.id] = when[p.id] or p end
	local shown = {}
	local bars = {}
	for i, bar in ipairs(guide.bars) do bars[i] = bar end
	local skills, race = ns.RaceSkills(char)
	local own = { "race" }
	for _, s in ipairs(skills) do if s.bar then own[#own + 1] = s.id end end
	if #own > 1 then
		GROUPS.race = { { 1, 12, "Skille rasowe: " .. race.name } }
		table.insert(bars, 2, own)
	end
	for _, bar in ipairs(bars) do
		for _, g in ipairs(GROUPS[bar[1]] or {}) do
			local list = {}
			for i = g[1], g[2] do
				local id = bar[i + 1]
				-- A form's own list repeats a few from the main one; within one kind each is shown once.
				if id and id ~= 0 and not (shown[id] and not FORM[bar[1]]) then list[#list + 1] = id shown[id] = true end
			end
			if #list > 0 and not (bar[1] == "main" and char.class == "WARRIOR") then
				y = draw.Title(g[3], y)
				for n, id in ipairs(list) do
					local c, r = (n - 1) % 7, math.floor((n - 1) / 7)
					local x, top = c * 99, y + r * 82
					local name = C_Spell.GetSpellName(id) or "?"
					local lv = when[id] and when[id].level or ns.SpellLevel(char.class, id)
					local have = me and Mine(id) ~= nil or not me and (lv or 1) <= level
					local f = draw.Icon(id, x + 24, top, 46, not have and "later" or nil, not have and lv and lv > level and tostring(lv) or "")
					f.why = not have and lv and lv > level and ("Dostaniesz na %d poziomie."):format(lv) or nil
					local at = me and have and Where(name, on, macros)
					if me and have then
						if lack[name] then f.live = true f.color(a, 1) elseif at then f.color({ 0.35, 0.8, 0.35 }, 1) end
					end
					local t = draw.Text(type(at) == "string" and at or name, x + 2, top + 50, type(at) == "string" and 13 or 12, 92, type(at) == "string" and 0.5 or 0.8, type(at) == "string" and 0.88 or 0.78, type(at) == "string" and 0.5 or 0.72)
					t:SetJustifyH("CENTER")
				end
				y = y + math.ceil(#list / 7) * 82 + 6
			end
		end
	end
	if me then
		draw.Text("Zielona ramka: masz to na pasku, a pod spodem widać przycisk. Świecąca: jeszcze nie masz. Szara: dostaniesz później.", 4, y, 13, 690, 0.7, 0.68, 0.62)
		y = y + 34
		for _, bar in ipairs(guide.bars) do if FORM[bar[1]] then
			draw.Text("Formy, postawy i ukrycie mają własny pasek. Wejdź w nie i kliknij jeszcze raz.", 4, y, 13, 690, 0.7, 0.68, 0.62)
			y = y + 20
			break
		end end
	end
	view.Fit(y + 10)
end

function ns.MakeBars(parent, inner)
	page = parent
	head = ns.Header(page)
	view = ns.Scroll(page, inner)
	view:SetPoint("TOPLEFT", 36, -118)
	view:SetPoint("BOTTOMRIGHT", -780 + 36 + inner, 30)
	draw = ns.Canvas(view.page)
	draw.Pulse(page)
end
