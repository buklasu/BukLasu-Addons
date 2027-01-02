-- Lights on the game's own windows: the next talent in the talent window, and the best reward of a quest.
local _, ns = ...
local Fill = ns.Fill

-- A frame of light round a button of the game: ours, only laid over it, never tied to it.
local function Light(color, thick, strong)
	local f = CreateFrame("Frame", nil, UIParent)
	f:SetFrameStrata("FULLSCREEN_DIALOG")
	f:EnableMouse(false)
	f.color = ns.Border(f, thick)
	f.color(color, 1)
	f.fill = Fill(f, "BACKGROUND", color[1], color[2], color[3], strong and 0.2 or 0.1)
	f.fill:SetAllPoints()
	if strong then
		local g = f:CreateAnimationGroup()
		local a = g:CreateAnimation("Alpha")
		a:SetFromAlpha(1) a:SetToAlpha(0.45) a:SetDuration(0.7)
		g:SetLooping("BOUNCE")
		f:SetScript("OnShow", function() g:Play() end)
	end
	f:SetScript("OnUpdate", function(self) if not self.on or not self.on:IsVisible() then self:Hide() end end)
	function f.Put(on, out)
		f.on = on
		f:ClearAllPoints()
		f:SetPoint("TOPLEFT", on, "TOPLEFT", -out, out)
		f:SetPoint("BOTTOMRIGHT", on, "BOTTOMRIGHT", out, -out)
		f:Show()
	end
	f:Hide()
	return f
end

---------------------------------------------------------------
-- Talents
---------------------------------------------------------------
local next, label, plan = nil, nil, {}
local function Clear(from)
	if not from and next then next:Hide() label:Hide() end
	for i = from or 1, #plan do plan[i]:Hide() end
end

local function Talents()
	local root = PlayerSpellsFrame or ClassTalentFrame
	local page = root and root.TalentsFrame
	if not page or not page:IsVisible() or not page.GetTalentButtonByNodeID or not ns.db.marks then return Clear() end
	local me = ns.Me()
	if not ns.Ranks() then return Clear() end
	local ahead = ns.ahead
	ns.ahead = 0 -- what you have now, also while the window shows a later level
	local road, at = ns.Road(me)
	ns.ahead = ahead
	local nodes = ns.TalentNodes()
	local function Button(p)
		local node = p and nodes[C_Spell.GetSpellName(p.id) or p.name] or p and nodes[p.name]
		local ok, b = pcall(page.GetTalentButtonByNodeID, page, node or -1)
		return ok and b and b:IsVisible() and b or nil
	end
	if not next then
		next = Light({ 0.3, 1, 0.4 }, 3, true)
		label = CreateFrame("Frame", nil, UIParent)
		label:SetFrameStrata("FULLSCREEN_DIALOG")
		label:SetSize(150, 24)
		Fill(label, "BACKGROUND", 0.03, 0.1, 0.04, 0.95):SetAllPoints()
		ns.Border(label)({ 0.3, 1, 0.4 }, 1)
		label.text = ns.PolishText(label, 14, "", 0.6, 1, 0.65)
		label.text:SetPoint("CENTER")
	end
	local p = at and road[at]
	local b = Button(p)
	if b then
		if next.on ~= b or not next:IsShown() then next.Put(b, 4) end
		label.text:SetText(("Teraz to: %d/%d"):format(p.rank, p.max))
		label:SetSize(label.text:GetStringWidth() + 20, 24)
		label:ClearAllPoints()
		label:SetPoint("BOTTOM", b, "TOP", 0, 8)
		label:Show()
	elseif next then next:Hide() label:Hide() end
	-- The rest of the way, pale.
	local n, seen = 0, { [p and p.id or 0] = true }
	for i = at or #(road or {}) + 1, #(road or {}) do
		local q = road[i]
		if not seen[q.id] then
			seen[q.id] = true
			local on = Button(q)
			if on then
				n = n + 1
				plan[n] = plan[n] or Light({ 1, 0.82, 0.2 }, 2)
				if plan[n].on ~= on or not plan[n]:IsShown() then plan[n].Put(on, 2) end
			end
		end
	end
	Clear(n + 1)
end

---------------------------------------------------------------
-- Quest rewards
---------------------------------------------------------------
local GREEN, GOLD, BLUE = { 0.35, 1, 0.45 }, { 1, 0.82, 0.15 }, { 0.45, 0.8, 1 }
local marks = {}
local function RewardButton(i)
	local all = QuestInfoRewardsFrame and QuestInfoRewardsFrame.RewardButtons
	return all and all[i] or _G["QuestInfoRewardsFrameQuestInfoItem" .. i] or _G["QuestInfoItem" .. i]
end
local function Mark(key, on, color, text, out, side)
	local m = marks[key]
	if not m then
		m = Light(color, 2, key == "best")
		m.tag = CreateFrame("Frame", nil, m)
		m.back = Fill(m.tag, "BACKGROUND", 0.04, 0.04, 0.03, 0.95)
		m.back:SetAllPoints()
		ns.Border(m.tag)(color, 1)
		m.text = ns.PolishText(m.tag, 12, "", color[1], color[2], color[3])
		m.text:SetPoint("CENTER")
		marks[key] = m
	end
	m.text:SetText(text)
	m.tag:SetSize(m.text:GetStringWidth() + 12, 17)
	m.tag:ClearAllPoints()
	if side == "low" then m.tag:SetPoint("BOTTOMRIGHT", m, "BOTTOMRIGHT", 0, -7) else m.tag:SetPoint("TOPRIGHT", m, "TOPRIGHT", 0, 7) end
	m.Put(on, out)
end

-- Which of the rewards is best to wear, and which brings most money: { best, percent, level or kind to learn, rich, money }
function ns.JudgeRewards()
	local best, most, shown, later, rich, money, missing = nil, 0, nil, nil, nil, 0, false
	for i = 1, GetNumQuestChoices and GetNumQuestChoices() or 0 do
		local link = GetQuestItemLink("choice", i)
		if not link then missing = true else
			local id = tonumber(link:match("item:(%d+)"))
			local name, _, _, _, _, _, _, _, _, _, sell = C_Item.GetItemInfo(link)
			if not name then missing = true end
			local count = select(3, GetQuestItemInfo("choice", i))
			local worth = (sell or 0) * (type(count) == "number" and count > 0 and count or 1)
			if worth > money then rich, money = i, worth end
			local ok, c = pcall(ns.Compare, link)
			if ok and c and not c.same then
				-- By what it adds to the whole character, not to its slot: a weapon may matter more than a new chest.
				local g, more = c.fair or 501, c.fairMore or 0 -- 501: an empty slot
				local gain, tried = ns.SimGain(ns.Me(), id)
				if tried and gain then g, more = gain >= 0.15 and 3 or 0, gain * 1000 end
				if g >= 3 and more > most then best, most, shown, later = i, more, g, c.early and ("od %d poziomu"):format(c.early) or c.learn and "najpierw naucz się tej broni" or nil end
			end
		end
	end
	return best, shown, later, rich, money, missing
end

local function Rewards(again)
	for _, m in pairs(marks) do m:Hide() end
	if not ns.db.marks or not GetNumQuestChoices or (GetNumQuestChoices() or 0) < 2 then return end
	local best, more, later, rich, money, missing = ns.JudgeRewards()
	if missing and (again or 0) < 4 then C_Timer.After(0.4, function() Rewards((again or 0) + 1) end) end
	local a, b = best and RewardButton(best), rich and RewardButton(rich)
	if a then Mark("best", a, GREEN, (more > 500 and "Dla ciebie: pusty slot" or ns.Me().level < 60 and ("Dla ciebie: +%.0f%%"):format(more) or "Dla ciebie najlepsze") .. (later and ", " .. later or ""), 2) end
	if b then Mark("rich", b, GOLD, "Najwięcej kasy: " .. ns.Money(money), a == b and 5 or 2, "low") end
end

---------------------------------------------------------------
-- Things in the bags that are better than yours: a thin arrow over its percent, in the lower right corner
---------------------------------------------------------------
local arrows = setmetatable({}, { __mode = "k" })
local FONT = "Interface\\AddOns\\BukLasuShopping\\fonts\\FiraSansCondensed-Medium.ttf"
local SHADE = { now = { 0.47, 0.92, 0.53 }, later = { 1, 0.67, 0.31 }, learn = { 1, 0.67, 0.31 }, spare = { 0.68, 0.71, 0.76 } }

local function Arrow(button)
	local f = CreateFrame("Frame", nil, button)
	f:SetAllPoints(button)
	f:SetFrameLevel(button:GetFrameLevel() + 6)
	f:EnableMouse(false)
	f.text = f:CreateFontString(nil, "OVERLAY")
	f.text:SetFont(FONT, 10, "OUTLINE")
	f.text:SetPoint("BOTTOMRIGHT", -2, 2)
	f.top = CreateFrame("Frame", nil, f)
	f.top:SetSize(8, 5)
	-- Two strokes, each with a darker and thicker one under it.
	f.lines = {}
	for i, l in ipairs({ { 3.2, 0 }, { 3.2, 1 }, { 1.3, 0 }, { 1.3, 1 } }) do
		local t = f.top:CreateLine(nil, i < 3 and "ARTWORK" or "OVERLAY")
		t:SetThickness(l[1])
		t:SetStartPoint(l[2] == 0 and "BOTTOMLEFT" or "TOP", f.top, 0, 0)
		t:SetEndPoint(l[2] == 0 and "TOP" or "BOTTOMRIGHT", f.top, 0, 0)
		f.lines[i] = t
	end
	arrows[button] = f
	return f
end

local function Tell(button, link, u)
	local f = arrows[button]
	if not u then if f then f:Hide() end return end
	f = f or Arrow(button)
	if f.link ~= link or f.kind ~= u[1] or f.p ~= u[2] then
		f.link, f.kind, f.p = link, u[1], u[2]
		local c = SHADE[u[1]]
		f.text:SetText(u[2] and (u[2] > 500 and "500+%" or ("%.0f%%"):format(math.min(999, math.max(1, u[2])))) or "")
		f.text:SetTextColor(c[1], c[2], c[3], 0.92)
		f.top:ClearAllPoints()
		if u[2] then f.top:SetPoint("BOTTOM", f.text, "TOP", 0, 1) else f.top:SetPoint("BOTTOMRIGHT", -5, 5) end
		for i, t in ipairs(f.lines) do if i < 3 then t:SetColorTexture(0, 0, 0, 0.85) else t:SetColorTexture(c[1], c[2], c[3], 0.92) end end
	end
	f:Show()
end

-- The buttons of the open bags: EllesmereUI keeps its own list, the game's frames give theirs.
local function Buttons(run)
	local own = _G.EUI_MainBagFrame
	if own and own:IsVisible() and type(own._itemSlots) == "table" then
		for _, b in pairs(own._itemSlots) do if b:IsVisible() then run(b, b:GetParent():GetID(), b:GetID()) end end
	end
	for _, name in ipairs({ "ContainerFrameCombinedBags", "ContainerFrame1", "ContainerFrame2", "ContainerFrame3", "ContainerFrame4", "ContainerFrame5" }) do
		local f = _G[name]
		if f and f.EnumerateValidItems and f:IsVisible() then
			for _, b in f:EnumerateValidItems() do run(b, b.GetBagID and b:GetBagID() or f:GetID(), b:GetID()) end
		end
	end
end

local function Bags()
	if not ns.db.arrows then for _, f in pairs(arrows) do f:Hide() end return end
	local left, all = 8, {} -- new things at a time, so that opening the bags stays smooth
	Buttons(function(b, bag, slot)
		local link = bag and bag >= 0 and bag <= 4 and C_Container.GetContainerItemLink(bag, slot) or nil
		if link and ns.Hidden(link) then link = nil end
		all[#all + 1] = { b, link, bag * 100 + slot }
		if link and left > 0 and ns.UpgradeOf(link, true) == nil then left = left - 1 ns.UpgradeOf(link) end
	end)
	if #all == 0 or left <= 0 then return end
	table.sort(all, function(x, y) return x[3] < y[3] end)
	local surplus, used = ns.Surplus(), {}
	for _, a in ipairs(all) do
		local u = a[2] and ns.UpgradeOf(a[2], true) or nil
		local s = a[2] and surplus[a[2]]
		if s then
			used[a[2]] = (used[a[2]] or 0) + 1
			if used[a[2]] > s.wear then u = u and { "spare", u[2] } end -- grey: a better one for the same place lies here too
		end
		Tell(a[1], a[2], u)
	end
end

local e = CreateFrame("Frame")
for _, name in ipairs({ "QUEST_COMPLETE", "QUEST_DETAIL", "QUEST_FINISHED" }) do e:RegisterEvent(name) end
e:SetScript("OnEvent", function(_, name)
	if not ns.db or not ns.Me() then return end
	if name == "QUEST_FINISHED" then for _, m in pairs(marks) do m:Hide() end else C_Timer.After(0.1, function() pcall(Rewards) end) end
end)
ns.ShowRewards = Rewards
local passed, quick = 0, 0
e:SetScript("OnUpdate", function(_, t)
	passed = passed + t
	if passed > 0.5 then passed = 0 if ns.db and ns.me and not InCombatLockdown() then pcall(Talents) end end
	quick = quick + t
	if quick > 0.15 then quick = 0 if ns.db and ns.me then local ok, why = pcall(Bags) if not ok then ns.db.bagsSay = tostring(why) end end end
end)
