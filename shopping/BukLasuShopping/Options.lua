-- What can be changed.
local _, ns = ...
local Text = ns.Text

local refresh = {}

function ns.MakeOptions(page)
	local y = 90
	local function check(text, about, get, set)
		local c = ns.Check(page, 24, function() set(not get()) ns.DrawOptions() end)
		c:SetPoint("TOPLEFT", 40, -y)
		local t = Text(page, 14, text)
		t:SetPoint("TOPLEFT", 76, -y - 1)
		local s = Text(page, 11, about, 0.7, 0.68, 0.62)
		s:SetPoint("TOPLEFT", 76, -y - 18)
		refresh[#refresh + 1] = function() c.Set(get()) end
		y = y + 46
	end
	local function flag(key) return function() return ns.db[key] end, function(v) ns.db[key] = v end end
	check("Open with the auction house", "And close with it.", flag("auto"))
	check("Remind me in cities", "One line in the chat when something is missing, and what is new after a level.", flag("remind"))
	check("Rotation bar on the screen", "Shift and drag moves it.", function() return ns.db.bar end, function(v) ns.db.bar = v ns.ShowBar(v) end)
	check("Upgrade in item tooltips", "How much better or worse a thing is for your build, enchants counted.", flag("tips"))
	check("Bags: what to sell", "Opens at a vendor, and puts a button on the bags. /path bags opens it too.", flag("bags"))
	check("Lights on talents and quest rewards", "The next talent, the best reward for you and the one that sells for most.", flag("marks"))
	check("Arrows in the bags", "A thin arrow on everything better than what you wear, with the percent from its tooltip. Grey: you carry a better one for the same place. Orange: not yet.", flag("arrows"))
	check("Button at the map", "/shop works without it too.", function() return not ns.db.icon.hide end, function(v)
		ns.db.icon.hide = not v
		local lib = LibStub("LibDBIcon-1.0")
		if v then lib:Show("BukLasuShopping") else lib:Hide("BukLasuShopping") end
	end)
	y = y + 8
	local size = ns.PercentSlider(page, "Window size", 40, -y, 150, 240, 50, 160, function() return ns.db.scale end, function(v) ns.db.scale = v end)
	size:HookScript("OnMouseUp", ns.Resize) -- when let go: it would run away from under the mouse
	refresh[#refresh + 1] = size.Refresh
	y = y + 40
	local limit = Text(page, 11, nil, 0.7, 0.68, 0.62)
	local function tell() limit:SetText(("Economy pays at most %s for one weapon or piece of gear at level %d."):format(ns.Money(ns.Limit(ns.Level(ns.Who()))), ns.Level(ns.Who()))) end
	local budget = ns.PercentSlider(page, "Economy limit", 40, -y, 150, 240, 25, 500, function() return ns.db.budget end, function(v) ns.db.budget = v tell() ns.plan = nil end)
	limit:SetPoint("TOPLEFT", 40, -y - 24)
	refresh[#refresh + 1] = function() budget.Refresh() tell() end
	y = y + 66
	local head = Text(page, 15, "Characters")
	head:SetPoint("TOPLEFT", 40, -y)
	ns.Paint(function(a) head:SetTextColor(a[1], a[2], a[3]) end)
	local about = Text(page, 11, "A character shows up here after you log in on it once.", 0.7, 0.68, 0.62)
	about:SetPoint("TOPLEFT", 40, -y - 20)
	local drop = ns.Button(page, "Forget one", 140, function(b)
		local out = {}
		for key, c in pairs(ns.db.chars) do
			if key ~= ns.me and c.name then out[#out + 1] = { ns.ClassColor(c.class, c.name), function() ns.Forget(key) end } end
		end
		if #out > 0 then ns.Drop(b, out) else ns.Say("Only this character is known.") end
	end)
	drop:SetPoint("TOPLEFT", 40, -y - 42)
	local reset = ns.Button(page, "Reset this list", 140, function()
		local c = ns.Who()
		c.bought, c.want, c.hide, c.pick, c.skip = {}, {}, {}, {}, {}
		ns.Changed()
		ns.Say("The list of " .. c.name .. " starts anew.")
	end)
	reset:SetPoint("LEFT", drop, "RIGHT", 8, 0)
	ns.Tip(reset, "Reset this list", "Forgets ticks, amounts and hidden things of the character chosen on the first page.")
end

function ns.DrawOptions() for _, fn in ipairs(refresh) do fn() end end
