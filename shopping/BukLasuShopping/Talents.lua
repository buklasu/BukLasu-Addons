-- The way through the talents: which point now, why, and the whole road to 60.
local _, ns = ...

function ns.Guide(char)
	local class = ns.GUIDE[char.class]
	return class and class[ns.Build(char).id], class and class.talents
end

---------------------------------------------------------------
-- What you have
---------------------------------------------------------------
local ranks, free, at, nodes = nil, nil, -10, {}
function ns.TalentNodes() return nodes end -- [name] = its place in the game's tree
-- [name of the talent] = points in it, and how many points wait. Only for the character you play.
function ns.Ranks()
	if ranks and GetTime() - at < 1 then return ranks, free end
	ranks, free, at = nil, nil, GetTime()
	local ok = pcall(function()
		local config = C_ClassTalents.GetActiveConfigID()
		local info = config and C_Traits.GetConfigInfo(config)
		local found = {}
		for _, tree in ipairs(info.treeIDs) do
			for _, node in ipairs(C_Traits.GetTreeNodes(tree)) do
				local n = C_Traits.GetNodeInfo(config, node)
				local entry = n and (n.activeEntry and n.activeEntry.entryID or n.entryIDs and n.entryIDs[1])
				local def = entry and C_Traits.GetEntryInfo(config, entry)
				def = def and def.definitionID and C_Traits.GetDefinitionInfo(def.definitionID)
				if def and def.spellID then
					found.any = true
					local name = C_Spell.GetSpellName(def.spellID)
					if name then nodes[name] = node found[name] = math.max(found[name] or 0, n.currentRank or n.ranksPurchased or 0) end
				end
			end
			if not free then
				local money = C_Traits.GetTreeCurrencyInfo(config, tree, false)
				free = money and money[1] and money[1].quantity
			end
		end
		ranks = found.any and found or nil
	end)
	if not ok then ranks = nil end
	return ranks, free
end

-- All 51 points in order: { id, name, rank, max, why, level, have }, and which of them is next.
function ns.Road(char)
	local guide, talents = ns.Guide(char)
	if not guide then return end
	local out, count, next = {}, {}, nil
	local have, wait
	if char == ns.Me() and (ns.ahead or 0) == 0 then have, wait = ns.Ranks() end
	local spent, early = 0, 0
	if have then
		for k, n in pairs(have) do if k ~= "any" then spent = spent + n end end
		-- Legacy points come before their level, so everything after them moves too.
		early = math.max(0, spent + (wait or 0) - math.max(0, char.level - 9))
	end
	for i = 1, #guide.order, 2 do
		local id = guide.order[i]
		local t = talents[id]
		for _ = 1, guide.order[i + 1] do
			count[id] = (count[id] or 0) + 1
			local p = { id = id, name = t[1], rank = count[id], max = t[2], why = t[4], worth = guide.worth and guide.worth[id], level = math.max(10, #out + 10 - early) }
			if have then
				p.have = (have[C_Spell.GetSpellName(id) or t[1]] or have[t[1]] or 0) >= p.rank
			else
				p.have = p.level < ns.Level(char)
			end
			out[#out + 1] = p
			if not p.have and not next then next = #out end
		end
	end
	return out, next, wait
end

-- Each of the two specs of a character keeps its own build here. A spec seen for the first time gets the build that its points fit best.
local function Fits(char, ranks)
	local best, most = nil, 4
	for _, b in ipairs(ns.CLASSES[char.class].builds) do
		local g, n = ns.GUIDE[char.class][b.id], 0
		for i = 1, g and #g.order or 0, 2 do
			local id = g.order[i]
			local name = C_Spell.GetSpellName(id)
			n = n + math.min(g.order[i + 1], name and ranks[name] or 0)
		end
		if n > most then best, most = b.id, n end
	end
	return best
end
function ns.FollowSpec()
	local char = ns.Me()
	local ask = C_SpecializationInfo and C_SpecializationInfo.GetActiveSpecGroup
	local ok, group = pcall(ask or error)
	if not char or not ok or type(group) ~= "number" or ns.Hidden(group) or char.group == group then return end
	char.byGroup = char.byGroup or {}
	if char.group then char.byGroup[char.group] = { ns.Build(char).id, char.style } end
	local first = not char.group
	char.group = group
	ranks, at = nil, -10
	local kept, have = char.byGroup[group], ns.Ranks()
	local build = kept and kept[1] or (not first or not char.build) and have and Fits(char, have) or nil
	if build and build ~= ns.Build(char).id then
		char.build, char.style, char.pick = build, kept and kept[2] or nil, {}
	end
	ns.Changed()
	if ns.RefreshRotation then ns.RefreshRotation() end
end

-- The game does not always say when the spec changes.
function ns.WatchTalentPlan() C_Timer.NewTicker(1, function() if ns.Me() and not InCombatLockdown() then ns.FollowSpec() end end) end

---------------------------------------------------------------
-- The page
---------------------------------------------------------------
local page, view, draw, head

local function Worth(p)
	if p.worth and p.worth > 30 then return "|cff7fe07fponad 30% obrażeń|r" end
	return p.worth and ("|cff7fe07f+%s%% obrażeń|r"):format((("%.1f"):format(p.worth)):gsub("%.0$", ""):gsub("%.", ",")) or nil
end

-- At 60 with nothing left to spend.
local function me60(char, wait) return ns.Level(char) >= 60 and wait == 0 end
ns.AllSpent = me60

function ns.DrawTalents()
	head()
	draw.Clear()
	local char = ns.Who()
	local road, next, wait = ns.Road(char)
	if not road then view.Fit(1) return end
	local y, a = 0, ns.Accent()

	-- The next point
	draw.Fill(0, 0, 700, 92, 0, 0, 0, 0.34)
	draw.Fill(0, 0, 4, 92, a[1], a[2], a[3], 1, 1)
	local p = next and road[next]
	local spent = me60(char, wait)
	if spent and p then
		draw.Text("Masz wydane wszystkie punkty", 18, 18, 20, nil, a[1], a[2], a[3])
		draw.Text("To jest droga do levelowania. Na 60 poziomie do rajdów i PvP talenty układa się inaczej, więc niczego tu nie zmieniaj, jeśli grasz swoim buildem.", 18, 46, 14, 660, 0.86, 0.84, 0.78)
		next = nil
	elseif p then
		local i = draw.Icon(p.id, 18, 14, 62)
		i.why, i.live = p.why, true
		draw.Text(ns.Level(char) < p.level and ("Następny punkt, na %d poziomie"):format(p.level) or wait and wait > 0 and ("Wydaj teraz, czeka %d"):format(wait) or "Wydaj teraz", 96, 12, 14, nil, a[1], a[2], a[3])
		draw.Text(p.name, 96, 30, 20, nil, 1, 1, 1, true)
		draw.Text(p.why, 96, 56, 15, 420)
		draw.Text(("%d z %d"):format(p.rank, p.max), 540, 14, 15, nil, 0.8, 0.78, 0.72)
		if p.worth then draw.Text(Worth(p), 540, 36, 15) draw.Text("każdy punkt, z symulatora", 540, 56, 12, nil, 0.7, 0.68, 0.62) end
	else
		draw.Text("Wszystkie punkty wydane. Gotowe!", 18, 32, 20, nil, a[1], a[2], a[3])
	end
	y = 104

	-- The whole road, ten points in a row
	y = draw.Title("Cała droga, punkt po punkcie", y)
	for i, q in ipairs(road) do
		local r, c = math.floor((i - 1) / 10), (i - 1) % 10
		local top = y + r * 60
		if c == 0 then draw.Text(("%d"):format(q.level), 6, top + 14, 16, nil, 0.8, 0.78, 0.72, true) end
		local f = draw.Icon(q.id, 44 + c * 65, top, 48, not q.have and i ~= next and "later" or nil, q.max > 1 and ("%d/%d"):format(q.rank, q.max) or "")
		f.why = ("Poziom %d. %s"):format(q.level, q.why)
		if q.have then f.color({ 0.35, 0.8, 0.35 }, 1) end
		if i == next then f.live = true f.color(a, 1) end
	end
	y = y + math.ceil(#road / 10) * 60 + 8

	-- And why
	y = draw.Title("Co po kolei i dlaczego", y)
	local i = 1
	while i <= #road do
		local q, n = road[i], 1
		while road[i + n] and road[i + n].id == q.id do n = n + 1 end
		local last = road[i + n - 1]
		local text, tall = draw.Text(q.why, 60, y + 25, 14, 470, 0.86, 0.84, 0.78)
		local h = math.max(52, 25 + tall + 9)
		draw.Fill(0, y, 700, h - 2, 0, 0, 0, 0.26)
		local f = draw.Icon(q.id, 10, y + 6, 38, not last.have and not (next and next >= i and next < i + n) and "later" or nil)
		f.why = q.why
		draw.Text(q.name .. (n > 1 and ("  |cffffd100x%d|r"):format(n) or ""), 60, y + 7, 14, nil, 1, 1, 1, true)
		draw.Text(n > 1 and ("poziom %d - %d"):format(q.level, last.level) or ("poziom %d"):format(q.level), 545, y + 7, 14, nil, a[1], a[2], a[3])
		draw.Text(last.have and "|cff7fe07fmasz|r" or q.worth and Worth(q) or "", 545, y + 25, 13, nil, 0.7, 0.68, 0.62)
		y = y + h
		i = i + n
	end
	draw.Text("Zielone liczby: o ile więcej obrażeń daje jeden punkt w gotowym buildzie. Policzone w symulatorze WoWSims Forever. Talenty bez liczby pomagają inaczej: szybciej biegasz, mniej pijesz, trudniej cię zabić.", 4, y + 8, 13, 690, 0.7, 0.68, 0.62)
	view.Fit(y + 60)
end

function ns.MakeTalents(parent, inner)
	page = parent
	head = ns.Header(page)
	view = ns.Scroll(page, inner)
	view:SetPoint("TOPLEFT", 36, -118)
	view:SetPoint("BOTTOMRIGHT", -780 + 36 + inner, 30)
	draw = ns.Canvas(view.page)
	draw.Pulse(page)
end
