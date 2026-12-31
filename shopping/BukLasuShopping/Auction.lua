-- The auction house: finding a thing with one click, and noticing what was bought.
local _, ns = ...
local handlers = ns.handlers

local function TSMOpen()
	if not TSM_API or not TSM_API.IsUIVisible then return false end
	local ok, on = pcall(TSM_API.IsUIVisible, "AUCTION")
	return ok and on or false
end

local last
function ns.Find(row)
	if row.kind == "enchant" then -- its first missing material
		for _, m in ipairs(row.mats) do if m.missing > 0 then return ns.Find(m) end end
		return
	end
	last = row.id
	ns.found = row.key
	if row.vendor then ns.Say(row.name .. " is sold by vendors.") end
	local house = AuctionHouseFrame
	if TSMOpen() then
		ns.ShowCopy("TSM: press Ctrl+C here, then Ctrl+V in Shopping search", row.name .. "/exact")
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
		if row.kind ~= "enchant" and row.kind ~= "soon" and row.missing > 0 and not row.vendor then
			list[#list + 1] = row
			if row.key == ns.found then at = #list end
		end
	end
	if #list == 0 then ns.Say("Everything on the list is bought.") return end
	ns.Find(list[at % #list + 1])
end

-- One search for all of it.
function ns.CopyAll()
	local out, seen = {}, {}
	for _, row in ipairs(ns.Shown(ns.GetPlan(ns.Who()))) do
		if row.kind ~= "enchant" and row.kind ~= "soon" and row.missing > 0 and not row.vendor and not seen[row.id] then
			seen[row.id] = true
			out[#out + 1] = row.name .. "/exact"
		end
	end
	if #out == 0 then ns.Say("Everything on the list is bought.") return end
	ns.ShowCopy(("%d things. Ctrl+C here, then Ctrl+V in TSM's Shopping search"):format(#out), table.concat(out, ";"))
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
