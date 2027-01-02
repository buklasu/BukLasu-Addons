-- The auction house: finding a thing with one click, and noticing what was bought.
local _, ns = ...
local handlers = ns.handlers

local function TSMOpen()
	if not TSM_API or not TSM_API.IsUIVisible then return false end
	local ok, on = pcall(TSM_API.IsUIVisible, "AUCTION")
	return ok and on or false
end

-- TSM's own search box, when its Shopping page is on the screen: the one with this pale text in it.
local HINTS = { ["Search the auction house"] = true, ["Enter Filter"] = true }
local function Hinted(frame)
	for _, r in ipairs({ frame:GetRegions() }) do
		if r.GetObjectType and r:GetObjectType() == "FontString" and HINTS[r:GetText() or ""] then return true end
	end
end
local box
local function TSMBox()
	if not TSM_API or not EnumerateFrames then return end
	if box and box:IsVisible() and (Hinted(box) or Hinted(box:GetParent())) then return box end
	box = nil
	local wide, most = nil, 260 -- without the pale text: its widest line to type in
	local f = EnumerateFrames()
	while f do
		local ok, yes = pcall(function()
			if not f.TSMSetScript or f:GetObjectType() ~= "EditBox" or not f:IsVisible() then return end
			if f:GetWidth() > most and f:GetScript("OnEnterPressed") then wide, most = f, f:GetWidth() end
			return Hinted(f) or f:GetParent() and Hinted(f:GetParent())
		end)
		if ok and yes then box = f return f end
		f = EnumerateFrames(f)
	end
	return TSMOpen() and wide or nil
end

-- Straight into TSM's search, as if typed there, and off it goes. false: that page is not open. An addon may not write to the clipboard.
function ns.TSMSearch(text)
	local ok, done = pcall(function()
		local b = TSMBox()
		local typed, enter = b and b:GetScript("OnTextChanged"), b and b:GetScript("OnEnterPressed")
		if not typed or not enter then return false end
		b:SetText(text)
		typed(b, true)
		enter(b)
		return true
	end)
	if not ok or not done then ns.db.tsmSays = ok and "no search box" or tostring(done) end -- to see later why not
	return ok and done or false
end

-- One thing, the way TSM itself does it after a shift-click on an item: from any of its pages it goes to the search. true: it took it.
function ns.TSMFind(id)
	local put = ChatEdit_InsertLink
	local link = TSM_API and put and select(2, C_Item.GetItemInfo(id))
	if not link or ChatEdit_GetActiveWindow and ChatEdit_GetActiveWindow() then return false end
	local ok, took = pcall(put, link)
	if not ok then ns.db.tsmSays = tostring(took) end
	return ok and took and true or false
end

local last
function ns.Find(row)
	if row.kind == "enchant" then -- its first missing material
		for _, m in ipairs(row.mats) do if m.missing > 0 and not m.skip then return ns.Find(m) end end
		return
	end
	last = row.id
	ns.found = row.key
	if row.vendor then ns.Say(row.name .. " is sold by vendors.") end
	local house = AuctionHouseFrame
	if ns.TSMFind(row.id) then ns.Say("TSM: " .. row.name)
	elseif TSMOpen() then
		if not ns.TSMSearch(row.name .. "/exact") then ns.ShowCopy("TSM: press Ctrl+C here, then Ctrl+V in Shopping search", row.name .. "/exact") end
	elseif house and house:IsShown() and house.SearchBar then
		local ok = pcall(function()
			if house.SetDisplayMode and AuctionHouseFrameDisplayMode then house:SetDisplayMode(AuctionHouseFrameDisplayMode.Buy) end
			house.SearchBar:SetSearchText(row.name)
			house.SearchBar:StartSearch()
		end)
		if not ok then ns.ShowCopy("Ctrl+C copies the name", row.name) end
	else
		ns.ShowCopy("Ctrl+C copies the name", row.name)
	end
	if ns.Refresh then ns.Refresh() end
end

-- Goes through the list one missing thing at a time.
function ns.FindNext()
	local plan = ns.GetPlan(ns.Who())
	local list, at = {}, 0
	for _, row in ipairs(ns.Shown(plan)) do
		if row.kind ~= "enchant" and row.kind ~= "soon" and row.missing > 0 and not row.skip and not row.vendor then
			list[#list + 1] = row
			if row.key == ns.found then at = #list end
		end
	end
	if #list == 0 then ns.Say("Everything on the list is bought.") return end
	ns.Find(list[at % #list + 1])
end

-- What is still to buy, in one part of the list or in all the open ones. A thing wanted twice is one line with both counts.
function ns.ToBuy(section)
	local plan, out, by = ns.GetPlan(ns.Who()), {}, {}
	for _, row in ipairs(section and plan.rows or ns.Shown(plan)) do
		if row.kind ~= "enchant" and (section and row.section == section or not section and row.kind ~= "soon") and row.missing > 0 and not row.skip and not row.vendor then
			local line = by[row.id]
			if not line then
				line = { name = row.name, n = 0, id = row.id }
				by[row.id] = line
				out[#out + 1] = line
			end
			line.n = line.n + row.missing
		end
	end
	return out
end

-- One search for a part of the list, or for all of it. TSM reads "/x10" as: buy no more than ten.
function ns.CopyAll(section, again)
	local list, out = ns.ToBuy(section), {}
	for i, line in ipairs(list) do out[i] = ("%s/exact/x%d"):format(line.name, line.n) end
	if #out == 0 then ns.Say("Nothing ticked here is left to buy.") return end
	local text = table.concat(out, ";")
	local function said() ns.Say(("TSM is looking for %d things."):format(#out)) end
	if ns.TSMSearch(text) then said() return end
	-- Another page of TSM: a search for the first thing opens the right one, then the whole list goes in.
	if TSMOpen() and not again and ns.TSMFind(list[1].id) then
		C_Timer.After(0.4, function() if ns.TSMSearch(text) then said() else ns.CopyAll(section, true) end end)
		return
	end
	local title = "Everything"
	for _, s in ipairs(ns.SECTIONS) do if s[1] == section then title = s[2] end end
	ns.ShowCopy(("%s: %d to buy"):format(title, #out), text,
		"Szybciej: otwórz w domu aukcyjnym TSM i kliknij ten przycisk jeszcze raz. Lista sama wpisze się w szukanie, bez kopiowania.\nRęcznie: Ctrl+C tutaj, potem Ctrl+V w polu szukania TSM i Enter.")
end

local function Got(id, n)
	local char = ns.Who()
	for _, row in ipairs(ns.GetPlan(char).rows) do
		if row.id == id then
			ns.AddBought(char, id, n)
			if char ~= ns.Me() then ns.Say(("%d x %s ticked off for %s. It comes to your mail, send it on."):format(n, row.name, char.name)) end
			ns.Changed()
			return
		end
	end
end

function handlers.COMMODITY_PURCHASED(id, n) Got(id, n) end

-- Weapons and gear: the event names only the auction, so its item is kept from the moment of buying.
local bids = {}
if C_AuctionHouse and C_AuctionHouse.PlaceBid then
	hooksecurefunc(C_AuctionHouse, "PlaceBid", function(auction)
		if not auction or ns.Hidden(auction) then return end
		local ok, info = pcall(C_AuctionHouse.GetAuctionInfoByID, auction)
		local frame = AuctionHouseFrame and AuctionHouseFrame.ItemBuyFrame
		local key = ok and info and info.itemKey or frame and frame:IsShown() and frame.itemKey
		bids[auction] = key and key.itemID or last
	end)
end
function handlers.AUCTION_HOUSE_PURCHASE_COMPLETED(auction)
	if bids[auction] then Got(bids[auction], 1) bids[auction] = nil end
end

ns.Listen()
