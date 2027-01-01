-- In the window of any item, wherever it is: is it better for your build than what you wear, enchants and both hands counted.
local _, ns = ...
local GREEN, RED, GREY = "|cff7fe07f", "|cffff7a5c", "|cffb8b2a4"

local function Percent(v)
	if not v then return GREEN .. "empty slot|r" end
	if v > 500 then return GREEN .. "far better|r" end
	return ("%s%+.0f%%|r"):format(v >= 0.5 and GREEN or v <= -0.5 and RED or GREY, v)
end

local function Verdict(c)
	if c.same then return "You wear it", 0.6, 0.85, 1 end
	if c.early then return "For later: level " .. c.early, 1, 0.82, 0.2 end
	local g = c.gain
	if c.sim then g = c.sim >= 0.15 and 3 or c.sim <= -0.15 and -3 or 0 end -- the simulator knows better than a sum of stats
	if not g or g >= 3 then
		if c.learn then return "BETTER, but learn " .. c.learn .. " first", 1, 0.6, 0.3 end
		return "BETTER: put it on", 0.4, 1, 0.4
	end
	if c.again and c.again >= 3 then return "Better only with " .. c.old.name .. " on it", 1, 0.82, 0.2 end
	if g > -3 then return "About the same", 0.8, 0.78, 0.72 end
	return "WORSE: keep yours", 1, 0.45, 0.35
end

function ns.TellItem(tip, link)
	local c = ns.Compare(link)
	if not c then return end
	local function row(a, b) tip:AddDoubleLine(a, b, 0.9, 0.88, 0.82, 1, 1, 1) end
	tip:AddLine(" ")
	local id = tonumber(link:match("item:(%d+)"))
	if id and not c.same and next(ns.Me().worn) then local gain, tried = ns.SimGain(ns.Me(), id) c.sim = tried and gain or nil end
	local text, r, g, b = Verdict(c)
	tip:AddDoubleLine("BukLasu Path", c.build, 1, 0.82, 0.12, 0.72, 0.7, 0.64)
	tip:AddLine(text, r, g, b)
	if c.learn then tip:AddLine(("You cannot hold %s yet%s."):format(c.learn, c.where and ": weapon master in " .. c.where or ""), 1, 0.6, 0.3, true) end
	if c.sim then row("In the fight simulator", ("%s%+.1f%% damage|r"):format(c.sim >= 0.15 and GREEN or c.sim <= -0.15 and RED or GREY, c.sim)) end
	if not c.same then
		row(c.own and "With its " .. c.own.name or c.old and "As it is, no enchant" or "Against yours", Percent(c.gain))
		if c.again then row("With your " .. c.old.name .. " on it", Percent(c.again)) end
		if c.partner then row(GREY .. "together with|r", c.partner) end
		if c.partner == false then tip:AddLine("You carry nothing for the " .. c.hand .. ", so it is counted empty.", 1, 0.6, 0.3, true) end
		if c.over then row(GREY .. "against|r", c.over) elseif c.into then row(GREY .. "goes into|r", c.into) end
	end
	if c.old and not c.old.known and not c.same then tip:AddLine("Your " .. c.old.name .. " cannot be counted.", 1, 0.6, 0.3, true) end
	if c.warn then tip:AddLine(c.warn, 1, 0.6, 0.3, true) end
	if c.hitNow then
		if c.same then row("Auto attack a second", ("%.1f"):format(c.hitNow))
		else
			row("Auto attack a second", ("%s%.1f now|r   %.1f with it"):format(GREY, c.hitNow, c.hitNew))
			if c.hitAgain then row("   with " .. c.old.name, ("%.1f"):format(c.hitAgain)) end
		end
	end
	if c.proc then
		if c.proc.stats.dps then row("|cff73b8ff" .. c.proc.name .. "|r, by itself", ("+%.1f dps"):format(c.proc.stats.dps))
		else tip:AddDoubleLine("|cff73b8ff" .. c.proc.name .. "|r", c.proc.known and "counted" or "cannot be counted", 1, 1, 1, 0.72, 0.7, 0.64) end
	end
	if #c.enchants > 0 then
		tip:AddLine("With an enchant, best first:", 0.72, 0.7, 0.64)
		for _, e in ipairs(c.enchants) do
			local worth = e.sim and ("%s+%.1f%% damage|r"):format(GREEN, e.sim) or (e.dps > 0 and ("|cffb8b2a4+%.1f dps|r  "):format(e.dps) or "") .. Percent(e.gain)
			row("   |cff73b8ff" .. e.name .. "|r" .. (e.on and GREEN .. " (on it)|r" or e.cheap and " |cffb8b2a4(cheap)|r" or ""), worth)
		end
	end
end

if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
	TooltipDataProcessor.AddTooltipPostCall(Enum.TooltipDataType.Item, function(tip, data)
		if tip ~= GameTooltip and tip ~= ItemRefTooltip or not ns.db or not ns.db.tips then return end
		pcall(function()
			local link = data and data.hyperlink
			if TooltipUtil and TooltipUtil.GetDisplayedItem then link = select(2, TooltipUtil.GetDisplayedItem(tip)) or link end
			if type(link) == "string" and not ns.Hidden(link) then ns.TellItem(tip, link) end
		end)
	end)
end

-- Two addons weighing the same item only confuse: asked once, and it can be turned on again in the game's addon list.
function ns.AskCheapUpgrades()
	if ns.db.askedCheap or not StaticPopupDialogs or not C_AddOns or not C_AddOns.IsAddOnLoaded or not C_AddOns.IsAddOnLoaded("CheapUpgrades") then return end
	ns.db.askedCheap = true
	StaticPopupDialogs.BUKLASU_CHEAP = { text = "BukLasu Path now tells how good an item is, enchants counted.\n\nTurn off Cheap Upgrades? Its arrows in the bags go away too.", button1 = YES or "Yes", button2 = NO or "No",
		OnAccept = function() C_AddOns.DisableAddOn("CheapUpgrades"); (C_UI and C_UI.Reload or ReloadUI)() end, timeout = 0, whileDead = true, hideOnEscape = true, preferredIndex = 3 }
	StaticPopup_Show("BUKLASU_CHEAP")
end
