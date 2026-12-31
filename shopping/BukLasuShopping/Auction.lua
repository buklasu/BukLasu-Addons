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
		for _, m in ipairs(row.mats) do if m.missing > 0 and not m.skip then return ns.Find(m) end end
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
				line = { name = row.name, n = 0 }
				by[row.id] = line
				out[#out + 1] = line
			end
			line.n = line.n + row.missing
		end
	end
	return out
end

-- One search for a part of the list, or for all of it. TSM reads "/x10" as: buy no more than ten.
function ns.CopyAll(section)
	local list, out = ns.ToBuy(section), {}
	for i, line in ipairs(list) do out[i] = ("%s/exact/x%d"):format(line.name, line.n) end
	if #out == 0 then ns.Say("Nothing ticked here is left to buy.") return end
	local title = "Everything"
	for _, s in ipairs(ns.SECTIONS) do if s[1] == section then title = s[2] end end
	ns.ShowCopy(("%s: %d to buy"):format(title, #out), table.concat(out, ";"),
		"1. Ctrl+C tutaj.   2. W domu aukcyjnym otwórz w TSM zakładkę Shopping.\n3. Kliknij pole szukania na górze, Ctrl+V i Enter.\nLiczba po x to ile sztuk brakuje. To, co kupisz, znika z następnej kopii.")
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
