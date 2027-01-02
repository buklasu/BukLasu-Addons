-- The first page: everything for the level you are now. What to do, how to fight, the tricks, what to look for on gear.
local _, ns = ...

local page, view, draw, head, Weapons
local function Upper(s) return ({ ["ł"] = "Ł" })[s:sub(1, 2)] and "Ł" .. s:sub(3) or s:sub(1, 1):upper() .. s:sub(2) end

-- When a skill comes: from the rotations, which know the level of every skill they show.
local levels
function ns.SpellLevel(class, id)
	if not levels then
		levels = {}
		for c, builds in pairs(ns.ROTATIONS) do
			levels[c] = {}
			for _, kinds in pairs(builds) do
				for _, kind in ipairs(type(kinds) == "table" and kinds or {}) do
					for g = 2, #kind do for _, s in ipairs(kind[g]) do if type(s) == "table" and not s.talent then levels[c][s[1]] = s.level or 1 end end end
				end
			end
		end
	end
	return levels[class] and levels[class][id]
end

local WORDS = { dps = "obrażenia broni", str = "siła", agi = "zręczność", sta = "wytrzymałość", int = "inteligencja", spi = "duch", ap = "siła ataku", sp = "moc zaklęć", heal = "moc leczenia",
	crit = "krytyk", hit = "trafienie", dodge = "unik", def = "obrona", mp5 = "mana co 5 sekund", rdps = "obrażenia łuku lub strzelby", scrit = "krytyk zaklęć", shit = "trafienie zaklęć" }
-- How much of a stat one good piece of gear has, to compare unlike things.
local USUAL = { dps = 6, rdps = 6, crit = 1, hit = 1, scrit = 1, shit = 1, dodge = 1, mp5 = 4, def = 6, ap = 20, sp = 12, heal = 22 }

-- The important skills on the way: from the talents and from the trainer.
local function Steps(char)
	local out, seen = {}, {}
	local guide = ns.Guide(char)
	local inBar = {}
	for _, bar in ipairs(guide.bars) do for i = 2, #bar do if bar[i] ~= 0 and bar[1] ~= "side" then inBar[bar[i]] = true end end end
	for _, p in ipairs(ns.Road(char) or {}) do if p.max == 1 and inBar[p.id] then out[#out + 1] = { p.level, p.id, p.why, true } seen[p.id] = true end end
	local data = ns.ROTATIONS[char.class] and ns.ROTATIONS[char.class][ns.Build(char).id]
	for _, kind in ipairs(data or {}) do
		for g = 2, #kind do for _, s in ipairs(kind[g]) do
			if type(s) == "table" and (s.level or 1) >= 10 and not s.talent and not seen[s[1]] and inBar[s[1]] then seen[s[1]] = true out[#out + 1] = { s.level, s[1], s[3] } end
		end end
	end
	table.sort(out, function(x, y) if x[1] ~= y[1] then return x[1] < y[1] end return x[2] < y[2] end)
	return out
end

local function Card(x, y, id, title, text, button, run, good)
	local a = ns.Accent()
	draw.Fill(x, y, 344, 66, 0, 0, 0, 0.32)
	draw.Fill(x, y, 3, 66, good and 0.4 or a[1], good and 0.85 or a[2], good and 0.4 or a[3], 1, 1)
	local i = draw.Icon(type(id) == "number" and id or nil, x + 12, y + 11, 44)
	if type(id) == "string" then i.tex:SetTexture(id) elseif type(id) == "table" then i.tex:SetTexture(id.icon) end
	draw.Text(title, x + 66, y + 10, 15, nil, good and 0.5 or a[1], good and 0.88 or a[2], good and 0.5 or a[3])
	draw.Text(text, x + 66, y + 30, 14, button and 186 or 270)
	if button then draw.Button(button, x + 260, y + 20, 76, 26, run) end
end

local function Short(names)
	if #names > 2 then return ("Razem %d, wszystkie są na liście niżej."):format(#names) end
	return table.concat(names, ", ")
end

-- Every skill of a card that has more than two, by icon and name, three in a line.
local function All(y, title, ids)
	if #ids < 3 then return y end
	local a = ns.Accent()
	local h = 30 + math.ceil(#ids / 3) * 34 + 4
	draw.Fill(0, y, 700, h, 0, 0, 0, 0.32)
	draw.Fill(0, y, 3, h, a[1], a[2], a[3], 1, 1)
	draw.Text(title, 12, y + 7, 14, nil, a[1], a[2], a[3])
	for i, id in ipairs(ids) do
		local x, top = 12 + (i - 1) % 3 * 229, y + 30 + math.floor((i - 1) / 3) * 34
		draw.Icon(id, x, top, 28)
		draw.Text(C_Spell.GetSpellName(id) or "?", x + 36, top + 6, 14, nil, 0.95, 0.93, 0.88, true)
	end
	return y + h + 6
end

-- Which weapons the class can learn, what they are worth to this build, and who teaches them.
local function Worth(w)
	if not w then return "nie dla ciebie", 0.55, 0.53, 0.48 end
	if w[1] > -0.5 then return "najlepsza", 0.5, 0.88, 0.5 end
	if w[1] > -4 then return ("dobra, %.1f%%"):format(w[1]), 0.75, 0.9, 0.5 end
	if w[1] > -15 then return ("słabsza, %.0f%%"):format(w[1]), 1, 0.72, 0.4 end
	return "nie warto", 1, 0.48, 0.36
end
function Weapons(char, y, level)
	local list, never, go = ns.WeaponSkills(char)
	local a = ns.Accent()
	y = draw.Title("Jakich broni możesz się nauczyć", y)
	if char.skills then
		local text = "Umiesz już to, co na twoim poziomie najlepsze. Nie musisz teraz nigdzie iść."
		if go then text = ("Warto teraz: %s. Uczy %s w %s."):format(ns.KindName(go.sub), go.masters[1][3], go.masters[1][2]) end
		draw.Fill(0, y, 700, 32, go and 0.5 or 0.1, go and 0.3 or 0.35, go and 0.05 or 0.1, 0.4)
		draw.Text(text, 10, y + 7, 15, nil, go and 1 or 0.6, go and 0.82 or 0.95, go and 0.3 or 0.6)
		if go then draw.Button(ns.HasArrow() and "Prowadź" or "Kopiuj /way", 600, y + 4, 94, 24, function() ns.Waypoint(go.masters[1]) end) end
		y = y + 38
	end
	if level < 20 and ns.CLASSES[char.class].weapons[6] and not (char.skills and char.skills[6]) then
		draw.Fill(0, y, 700, 32, 0.5, 0.12, 0.05, 0.4)
		draw.Text("Broń drzewcowa (polearms) dopiero od 20 poziomu. Wcześniej nie idź, trener cię nie nauczy.", 10, y + 7, 15, nil, 1, 0.66, 0.5)
		y = y + 38
	end
	draw.Text("Teraz", 236, y, 12, nil, 0.72, 0.7, 0.64)
	if level < 60 then draw.Text("Na 60", 340, y, 12, nil, 0.72, 0.7, 0.64) end
	draw.Text("Kto uczy", 440, y, 12, nil, 0.72, 0.7, 0.64)
	y = y + 18
	local arrow = ns.HasArrow()
	for _, o in ipairs(list) do
		local name, english = ns.KindName(o.sub)
		local lines = o.known and 1 or math.max(1, #o.masters)
		local h = math.max(42, lines * 34 + 6)
		draw.Fill(0, y, 700, h, 0, 0, 0, 0.28)
		draw.Fill(0, y, 3, h, o.known and 0.4 or a[1], o.known and 0.85 or a[2], o.known and 0.4 or a[3], 1, 1)
		local item = (o.now or o.later or {})[2]
		local i = draw.Icon(nil, 10, y + 5, 32)
		i.tex:SetTexture(item and item.icon or "Interface\\Icons\\INV_Misc_QuestionMark")
		i:SetAlpha(item and 1 or 0.35)
		draw.Text(Upper(name), 50, y + 4, 15)
		draw.Text(english, 50, y + 24, 12, nil, 0.62, 0.6, 0.55, true)
		local t, r, g, b = Worth(o.now)
		if o.sub == 6 and level < 20 then t = "od 20 poziomu" end
		draw.Text(t, 236, y + 11, 14, nil, r, g, b)
		if level < 60 then
			t, r, g, b = Worth(o.later)
			draw.Text(t, 340, y + 11, 14, nil, r, g, b)
		end
		if o.known then draw.Text("Już umiesz", 440, y + 11, 14, nil, 0.5, 0.88, 0.5)
		elseif #o.masters == 0 then draw.Text("Umiesz od początku", 440, y + 11, 14, nil, 0.5, 0.88, 0.5)
		else
			for n, m in ipairs(o.masters) do
				local top = y + 4 + (n - 1) * 34
				draw.Text(m[2], 440, top, 14, nil, 1, 0.82, 0.3)
				draw.Text(m[3] .. (o.sub == 6 and "  (20 poziom, 1g)" or ""), 440, top + 17, 12, nil, 0.8, 0.78, 0.72)
				draw.Button(arrow and "Prowadź" or "Kopiuj /way", 600, top + 4, 94, 24, function() ns.Waypoint(m) end)
			end
		end
		y = y + h + 3
	end
	if #never > 0 then
		local names = {}
		for i, sub in ipairs(never) do names[i] = ns.KindName(sub) end
		local _, h = draw.Text("Tych ta klasa nie nauczy się nigdy: " .. table.concat(names, ", ") .. ".", 4, y + 4, 14, 690, 1, 0.6, 0.5)
		y = y + h + 6
	end
	local _, h = draw.Text((char.skills and "" or "Część z nich możesz umieć już na starcie, to zależy od rasy. ") .. "Nauka kosztuje 10s, a broń drzewcowa 1g i wymaga 20 poziomu. Procenty: o ile słabsza jest najlepsza taka broń dla tego buildu.", 4, y + 4, 13, 690, 0.7, 0.68, 0.62)
	return y + h + 18
end

function ns.DrawGuide()
	head()
	draw.Clear()
	local char, a, m = ns.Who(), ns.Accent(), ns.Metal()
	local guide, level, me = ns.Guide(char), ns.Level(char), char == ns.Me() and (ns.ahead or 0) == 0
	if not guide then view.Fit(1) return end
	local road, next, wait = ns.Road(char)
	local steps = Steps(char)

	-- What this build is
	local _, tall = draw.Text(guide.about, 4, 0, 16, 690, 0.98, 0.95, 0.88)
	local y = tall + 14

	-- The way to 60 in pictures
	local L, R = 22, 682
	local function X(lv) return L + (lv - 10) / 50 * (R - L) end
	draw.Fill(L, y + 50, R - L, 6, 0, 0, 0, 0.7)
	local got = math.max(10, math.min(60, level))
	draw.Fill(L, y + 50, math.max(2, X(got) - L), 6, a[1], a[2], a[3], 0.95, 1)
	-- The talents come first, the trainer's skills go where there is room left.
	local taken = {}
	local function Room(x) for _, o in ipairs(taken) do if math.abs(o - x) < 41 then return false end end return true end
	for pass = 1, 2 do for _, s in ipairs(steps) do
		local x = X(math.min(60, s[1])) - 18
		if (s[4] or false) == (pass == 1) and x < R - 10 and Room(x) then
			taken[#taken + 1] = x
			local f = draw.Icon(s[2], x, y + 2, 36, s[1] > level and "later" or nil)
			f.why = ("Poziom %d. %s"):format(s[1], s[3] or "")
			f:SetAlpha(s[1] > level and 0.75 or 1)
			draw.Text(tostring(s[1]), x + 10, y + 60, 12, nil, s[1] > level and 0.65 or a[1], s[1] > level and 0.63 or a[2], s[1] > level and 0.58 or a[3], true)
			draw.Fill(x + 17, y + 40, 2, 10, m[1], m[2], m[3], 0.9)
		end
	end end
	draw.Fill(X(got) - 5, y + 47, 10, 12, 1, 1, 1, 1, 2)
	y = y + 86

	-- Do this now
	y = draw.Title("Teraz zrób", y)
	local p = next and road[next]
	if ns.AllSpent(char, wait) then p = nil end
	if p then
		local now = me and (wait and wait > 0 or not wait and p.level <= level) or not me and p.level == level
		Card(0, y, p.id, now and "Wydaj punkt talentu" or ("Następny talent: %d poziom"):format(math.max(p.level, level + 1)), ("%s %d/%d"):format(p.name, p.rank, p.max), "Zobacz", function() ns.Open("talents") end)
	else Card(0, y, 5019, "Talenty gotowe", "Wszystkie punkty wydane.", nil, nil, true) end
	local learn = {}
	for _, s in ipairs(steps) do
		if not s[4] and s[1] <= level and (me and not C_Spell.GetSpellInfo(C_Spell.GetSpellName(s[2]) or "") or not me and s[1] == level) then learn[#learn + 1] = s end
	end
	if #learn > 0 then
		local names = {}
		for i, s in ipairs(learn) do names[i] = C_Spell.GetSpellName(s[2]) end
		Card(356, y, learn[1][2], "Idź do trenera", Short(names))
	else
		local coming
		for _, s in ipairs(steps) do if s[1] > level and not coming then coming = s end end
		if coming then Card(356, y, coming[2], ("Następny skok: %d poziom"):format(coming[1]), C_Spell.GetSpellName(coming[2]) or "?") else Card(356, y, "Interface\\Icons\\INV_Misc_Book_09", "Umiejętności", "Masz już wszystkie ważne.", nil, nil, true) end
	end
	y = y + 74
	local off = me and ns.NotOnBars(char) or {}
	if #off > 0 then
		local names = {}
		for i, id in ipairs(off) do names[i] = C_Spell.GetSpellName(id) end
		Card(0, y, off[1], "Brakuje na paskach", Short(names), "Wrzuć", function() ns.FillBars(char) end)
	else
		Card(0, y, "Interface\\Icons\\INV_Misc_Gear_01", me and "Paski gotowe" or "Umiejętności na paskach", me and "Masz na nich wszystko." or "Czego będziesz używać.", "Zobacz", function() ns.Open("bars") end, me)
	end
	local plan = ns.GetPlan(char)
	if plan.missing > 0 then Card(356, y, "Interface\\Icons\\INV_Misc_Bag_10_Green", ("Do kupienia: %d"):format(plan.missing), ("za około %s"):format(ns.Money(plan.cost)), "Lista", function() ns.Open("shop") end)
	else Card(356, y, "Interface\\Icons\\INV_Misc_Bag_10_Green", "Zakupy zrobione", "Masz wszystko na ten poziom.", nil, nil, true) end
	y = y + 74
	local _, _, arm = ns.WeaponSkills(char)
	if arm then
		local item, m = arm.now[2], arm.masters[1]
		Card(0, y, item, "Naucz się nowej broni", Upper(ns.KindName(arm.sub)) .. ", " .. m[2], ns.HasArrow() and "Prowadź" or "/way", function() ns.Waypoint(m) end)
		y = y + 74
	end
	local taught = {}
	for i, l in ipairs(learn) do taught[i] = l[2] end
	y = All(y, "Do nauczenia u trenera", taught)
	y = All(y, "Brakuje na paskach", off) + 6

	-- How to fight
	local band, till
	for i, b in ipairs(guide.play) do if level >= b[1] or i == 1 then band, till = b, guide.play[i + 1] and guide.play[i + 1][1] - 1 or 60 end end
	y = draw.Title(("Jak grać na poziomie %d - %d"):format(band[1], till), y)
	for i = 2, 4 do
		local _, h = draw.Text(band[i], 52, y + 11, 15, 630)
		h = math.max(44, h + 20)
		draw.Fill(0, y, 700, h, 0, 0, 0, 0.28)
		draw.Fill(0, y, 38, h, a[1], a[2], a[3], 0.16, 1)
		draw.Text(tostring(i - 1), 14, y + h / 2 - 11, 20, nil, a[1], a[2], a[3], true)
		y = y + h + 3
	end
	draw.Button("Cała rotacja w obrazkach", 0, y + 4, 220, 28, function() ns.Open("rotation") end)
	y = y + 46

	y = Weapons(char, y, level)

	-- The race
	local skills, race = ns.RaceSkills(char)
	if race then
		y = draw.Title((char.look and "Rasa: " or "Twoja rasa: ") .. race.name, y)
		draw.Button("Zmień rasę", 580, y - 34, 120, 22, function(b) ns.Drop(b, ns.RaceChoice(char)) end)
		for _, s in ipairs(skills) do
			local x, name = s.use and 64 or 44, C_Spell.GetSpellName(s.id) or "?"
			local top = y + 6
			draw.Text(name, x, top, 14, nil, 1, 1, 1, true)
			draw.Text(({ use = "mocniejsze ciosy i czary", save = "ratunek", after = "po walce", way = "w drodze" })[s.use] or "działa samo", 520, top, 13, nil, 0.72, 0.7, 0.64)
			local h = 19
			if s.when then
				local _, t = draw.Text(s.when, x, top + h, 14, 620, a[1], a[2], a[3])
				h = h + t + 2
			end
			local _, t = draw.Text(s.what, x, top + h, 14, 620, 0.86, 0.84, 0.78)
			h = math.max(s.use and 56 or 38, h + t + 14)
			draw.Fill(0, y, 700, h, 0, 0, 0, 0.26)
			draw.Icon(s.id, s.use and 10 or 12, y + 6, s.use and 42 or 24).why = s.when
			y = y + h + 3
		end
		y = y + 12
	end

	-- Tricks
	y = draw.Title("Sztuczki najlepszych graczy", y)
	for _, t in ipairs(guide.tips) do
		local _, h = draw.Text(t, 28, y + 7, 15, 660)
		h = h + 14
		draw.Fill(0, y, 700, h, 0, 0, 0, 0.24)
		draw.Fill(10, y + 13, 7, 7, a[1], a[2], a[3], 1, 1)
		y = y + h + 3
	end
	y = y + 12

	-- What to look for
	y = draw.Title("Czego szukać na rzeczach", y)
	local list, most = {}, 0
	for k, v in pairs(ns.Weights(char, level)) do
		local caster = ns.Build(char).role == "spell" or ns.Build(char).role == "heal"
		if WORDS[k] and v > 0 and not (caster and (k == "crit" or k == "hit" or k == "dps")) then
			local worth = v * (USUAL[k] or 9)
			list[#list + 1] = { WORDS[k], worth }
			most = math.max(most, worth)
		end
	end
	table.sort(list, function(q, r) if q[2] ~= r[2] then return q[2] > r[2] end return q[1] < r[1] end)
	for i = 1, math.min(5, #list) do
		draw.Text(list[i][1], 4, y + 2, 15, nil, i == 1 and a[1] or 0.95, i == 1 and a[2] or 0.93, i == 1 and a[3] or 0.88)
		draw.Fill(230, y + 4, 460, 14, 0, 0, 0, 0.5)
		draw.Fill(230, y + 4, math.max(4, 460 * list[i][2] / most), 14, a[1], a[2], a[3], i == 1 and 0.9 or 0.55, 1)
		y = y + 24
	end
	draw.Text("Dłuższy pasek to więcej pożytku z jednej dobrej rzeczy z tą cechą na twoim poziomie.", 4, y + 4, 13, 690, 0.7, 0.68, 0.62)
	view.Fit(y + 34)
end

function ns.MakeGuide(parent, inner)
	page = parent
	head = ns.Header(page)
	view = ns.Scroll(page, inner)
	view:SetPoint("TOPLEFT", 36, -118)
	view:SetPoint("BOTTOMRIGHT", -780 + 36 + inner, 30)
	draw = ns.Canvas(view.page)
	draw.Pulse(page)
end
