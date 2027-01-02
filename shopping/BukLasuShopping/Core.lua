-- Characters, what they have and wear, prices, and the events that keep it all fresh.
local ADDON, ns = ...
BukLasuShopping = ns

local DEFAULTS = { mode = "eco", budget = 100, auto = true, remind = true, scale = 100, bar = false, icon = {}, chars = {}, looks = {}, closed = {}, free = {}, tips = true, bags = true, marks = true, arrows = true }
local EQUIP = { [1] = 1, [2] = 2, [3] = 3, [5] = 5, [6] = 6, [7] = 7, [8] = 8, [9] = 9, [10] = 10, [11] = 11, [12] = 12, [13] = 13, [14] = 14, [15] = 15, [16] = 16, [17] = 17, [18] = 18 }
-- weapon subclass -> the skill it needs
local SKILL = { [0] = 44, [1] = 172, [2] = 45, [3] = 46, [4] = 54, [5] = 160, [6] = 229, [7] = 43, [8] = 55, [10] = 136, [13] = 473, [15] = 173, [16] = 176, [18] = 226, [19] = 228 }
local STAT = {
	ITEM_MOD_STRENGTH_SHORT = "str", ITEM_MOD_AGILITY_SHORT = "agi", ITEM_MOD_STAMINA_SHORT = "sta", ITEM_MOD_INTELLECT_SHORT = "int",
	ITEM_MOD_SPIRIT_SHORT = "spi", ITEM_MOD_ATTACK_POWER_SHORT = "ap", ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "rap",
	ITEM_MOD_SPELL_POWER_SHORT = "sp", ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "sp", ITEM_MOD_SPELL_HEALING_DONE_SHORT = "heal",
	ITEM_MOD_MANA_REGENERATION_SHORT = "mp5", ITEM_MOD_HEALTH_REGENERATION_SHORT = "hp5", ITEM_MOD_DAMAGE_PER_SECOND_SHORT = "dps",
	RESISTANCE0_NAME = "ar", ITEM_MOD_EXTRA_ARMOR_SHORT = "barmor", ITEM_MOD_HIT_RATING_SHORT = "hit", ITEM_MOD_CRIT_RATING_SHORT = "crit",
}
local RATING = { hit = 10, crit = 14 } -- rating for one percent at level 60

ns.CLASSNAMES = { DRUID = "Druid", HUNTER = "Hunter", MAGE = "Mage", PALADIN = "Paladin", PRIEST = "Priest", ROGUE = "Rogue", SHAMAN = "Shaman", WARLOCK = "Warlock", WARRIOR = "Warrior" }
ns.CLASSORDER = { "DRUID", "HUNTER", "MAGE", "PALADIN", "PRIEST", "ROGUE", "SHAMAN", "WARLOCK", "WARRIOR" }

function ns.Hidden(v) return issecretvalue and issecretvalue(v) or false end
function ns.Say(text) print("|cff73b8ff" .. ns.NAME .. "|r: " .. text) end

---------------------------------------------------------------
-- Characters
---------------------------------------------------------------
-- The one you play, and the one whose list is on the screen: shop on the main one for a low one.
function ns.Me() return ns.me and ns.db.chars[ns.me] end
function ns.Who() return ns.view and (ns.db.chars[ns.view] or ns.db.looks[ns.view]) or ns.Me() end
function ns.IsMe() return ns.Who() == ns.Me() end

function ns.View(key)
	ns.view = key
	ns.ahead = 0
	ns.Changed()
	if ns.RefreshRotation then ns.RefreshRotation() end
end

-- Any class, also one you do not play yet: its own list and its rotations.
function ns.ViewClass(class)
	local looks = ns.db.looks
	looks[class] = looks[class] or { name = ns.CLASSNAMES[class], class = class, look = true, level = ns.Me().level, bought = {}, counts = {}, worn = {}, want = {}, hide = {}, pick = {}, skip = {} }
	local look, own = looks[class], ns.Race(ns.Me())
	if not look.race and own and ns.CanBe(own, class) then look.race = own.key end
	ns.View(class)
end

-- Straight to a level, from 1 to 60; ns.ahead is how far that is from the character's own.
function ns.GoLevel(level)
	local char = ns.Who()
	level = math.max(1, math.min(60, level))
	if char.look then char.level = level else ns.ahead = level - char.level end
	ns.forDual = nil
	ns.Changed()
end

-- One level up or down.
function ns.Step(by)
	ns.GoLevel(ns.Level(ns.Who()) + by)
end

function ns.Forget(key)
	if key == ns.me then return end
	ns.db.chars[key] = nil
	if ns.view == key then ns.view = ns.me end
	ns.Changed()
end

function ns.Build(char)
	local builds = ns.CLASSES[char.class].builds
	for _, b in ipairs(builds) do if b.id == char.build then return b end end
	for _, b in ipairs(builds) do if b.first then return b end end
	return builds[1]
end

function ns.Style(char)
	local b = ns.Build(char)
	for _, h in ipairs(b.hands) do if h == char.style then return h end end
	return b.hands[1]
end

function ns.Level(char) return math.max(1, math.min(60, char.level + (ns.ahead or 0))) end
-- The build with the way its weapons are held, where there is more than one.
local HOLD = { ["2h"] = "2H", dual = "dual wield", shield = "shield", off = "off hand" }
function ns.BuildName(char)
	local b, h = ns.Build(char), ns.Style(char)
	if #b.hands < 2 then return b.name end
	local from = ns.CLASSES[char.class].dual or 0
	if h == "dual" and ns.Level(char) < (from > 0 and from or 61) then h = "2h" end
	return b.name .. ", " .. HOLD[h]
end
-- The level at which two weapons come, for a build that would hold them and is not there yet; otherwise nil.
function ns.DualFrom(char)
	local from = ns.CLASSES[char.class].dual or 0
	if from <= ns.Level(char) then return end
	for _, h in ipairs(ns.Build(char).hands) do if h == "dual" then return from end end
end
function ns.Mode(char) return char.mode or ns.db.mode end

-- What the game says an item gives, in the same words as the gear list.
function ns.ItemStats(link)
	-- without its enchant, which is counted on its own
	local raw = C_Item.GetItemStats((link:gsub("(item:%d+):%d+", "%1:")))
	local known = ns.KnownStats(tonumber(link:match("item:(%d+)") or ""))
	if not raw and not known then return end
	local out = {}
	for key, v in pairs(raw or {}) do
		local k = STAT[key]
		if k and not ns.Hidden(v) then out[k] = math.max(out[k] or 0, v / (RATING[k] or 1)) end
	end
	-- The game leaves out what stands under "Equip:", the lists of this addon have it. What the game has more is from a name like "of the Monkey".
	if known then
		local spell = known.sp or known.heal
		for k in pairs(known) do if k:sub(1, 3) == "sp_" then spell = true end end
		if spell then out.sp, out.heal = nil, nil end
		if known.scrit or known.crit then out.crit, out.scrit = nil, nil end
		if known.shit or known.hit then out.hit, out.shit = nil, nil end
		for k, v in pairs(known) do out[k] = v end
	end
	-- Spell power that no list knows of is read from the thing's own window.
	local spell = out.sp or out.heal
	for k in pairs(out) do if k:sub(1, 3) == "sp_" then spell = true end end
	if not spell and C_TooltipInfo and C_TooltipInfo.GetHyperlink then
		pcall(function()
			for _, line in ipairs(C_TooltipInfo.GetHyperlink(link).lines) do
				local text = line.leftText
				if type(text) == "string" and not ns.Hidden(text) then
					local n = text:match("^Equip: Increases damage and healing done by magical spells and effects by up to (%d+)")
					if n then out.sp = tonumber(n) end
				end
			end
		end)
	end
	return out
end

-- A weapon's seconds between two swings, read from its own window.
function ns.WeaponSpeed(link)
	if not C_TooltipInfo or not C_TooltipInfo.GetHyperlink then return end
	local ok, data = pcall(C_TooltipInfo.GetHyperlink, link)
	for _, line in ipairs(ok and data and data.lines or {}) do
		local text = line.rightText
		if type(text) == "string" and not ns.Hidden(text) then
			local whole, part = text:match("(%d)[%.,](%d%d)")
			if whole then return tonumber(whole .. "." .. part) end
		end
	end
end

local function Remember()
	local me = ns.Me()
	if not me then return end
	local counts = {}
	for bag = 0, 5 do
		for slot = 1, C_Container.GetContainerNumSlots(bag) or 0 do
			local id = C_Container.GetContainerItemID(bag, slot)
			if id then counts[id] = false end
		end
	end
	-- Also what was asked for before, as it may sit in the bank.
	for id in pairs(me.bought) do counts[id] = false end
	for id in pairs(me.counts) do counts[id] = false end
	for id in pairs(counts) do
		local n = C_Item.GetItemCount(id, true) or 0
		counts[id] = n > 0 and n or nil
	end
	-- What came out of the mail is no longer on its way.
	for id, n in pairs(me.bought) do
		local came = (counts[id] or 0) - (me.counts[id] or 0)
		if came > 0 then
			n = n - came
			me.bought[id] = n > 0 and n or nil
		end
	end
	me.counts = counts
	me.worn = {}
	for slot in pairs(EQUIP) do
		local link = GetInventoryItemLink("player", slot)
		if link and not ns.Hidden(link) then
			local id, _, _, loc, icon, class, sub = C_Item.GetItemInfoInstant(link)
			local enchant = tonumber(link:match("item:%d+:(%d*)") or "") or 0
			me.worn[slot] = { id = id, link = link, name = link:match("%[(.-)%]"), icon = icon, class = class, sub = sub,
				two = loc == "INVTYPE_2HWEAPON", enchanted = enchant > 0, stats = ns.ItemStats(link), ench = enchant > 0 and enchant or nil, speed = class == 2 and ns.WeaponSpeed(link) or nil }
		end
	end
	local sign = {}
	for slot, on in pairs(me.worn) do sign[#sign + 1] = ("%02d.%d.%d"):format(slot, on.id, on.ench or 0) end
	table.sort(sign)
	me.sign = table.concat(sign, " ") -- to see whether what the launcher counted still fits
	local enchanter = C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID and select(2, pcall(C_SkillInfo.GetSkillLineInfoByID, 333))
	me.enchanting = nil
	if type(enchanter) == "table" and enchanter.maxRank and not ns.Hidden(enchanter.maxRank) and enchanter.maxRank > 0 then
		me.enchanting = enchanter.rank or enchanter.skillRank or enchanter.currentRank or enchanter.maxRank
	elseif (IsPlayerSpell or IsSpellKnown or error) and select(2, pcall(IsPlayerSpell or IsSpellKnown, 13262)) == true then me.enchanting = math.min(300, me.level * 5) end
	me.skills = {}
	if C_SkillInfo and C_SkillInfo.GetSkillLineInfoByID then
		local any
		for sub, id in pairs(SKILL) do
			local ok, info = pcall(C_SkillInfo.GetSkillLineInfoByID, id)
			if ok and info and info.maxRank and not ns.Hidden(info.maxRank) and info.maxRank > 0 then me.skills[sub] = true any = true end
		end
		if not any then me.skills = nil end -- the game did not answer: allow all
	else
		me.skills = nil
	end
	local gold = GetMoney()
	if not ns.Hidden(gold) then me.gold = gold end
end
ns.Remember = Remember

function ns.Bought(char, id) return char.bought[id] or 0 end
function ns.Have(char, id)
	return char.counts[id] or 0
end
-- Enchant materials may lie with the one who shops.
function ns.HaveMat(char, id)
	local n = ns.Have(char, id)
	if char ~= ns.Me() then n = n + ns.Have(ns.Me(), id) end
	return n
end

function ns.AddBought(char, id, n)
	local now = math.max(0, ns.Bought(char, id) + n)
	char.bought[id] = now > 0 and now or nil
	-- Its first count, so that the mail can be told apart from what was there.
	if char == ns.Me() and not char.counts[id] then
		local have = C_Item.GetItemCount(id, true) or 0
		char.counts[id] = have > 0 and have or nil
	end
end

---------------------------------------------------------------
-- Prices
---------------------------------------------------------------
local prices = {}
-- The TSM program hands its prices over in TradeSkillMaster_AppHelper at the login. The newest TSM addon does not read them there any more,
-- while the program may still write them only there; so they are kept here too, and used when TSM itself has none.
local feed = {}
local function Feed(tag, realm, data)
	if type(tag) ~= "string" or type(data) ~= "string" or not tag:find("^AUCTIONDB_") then return end
	local part = tag:find("REGION") and "region" or tag == "AUCTIONDB_NON_COMMODITY_DATA" and "now" or tag == "AUCTIONDB_NON_COMMODITY_SCAN_STAT" and "stat"
	if not part or part == "region" and tag ~= "AUCTIONDB_REGION_STAT" then return end
	local mine = UnitFactionGroup and UnitFactionGroup("player")
	local other = mine == "Horde" and "Alliance" or "Horde"
	if part ~= "region" and type(realm) == "string" and mine and realm:find(other, 1, true) then return end -- the other side's auction house
	local time = tonumber(data:sub(1, 200):match("downloadTime=(%d+)") or "") or 0
	if feed[part] and feed[part].time >= time then return end
	local at = data:find(",data={", 1, true)
	feed[part] = { time = time, data = at and data:sub(at + 6) or data }
	if part == "now" and time > (ns.priceTime or 0) then ns.priceTime = time end
end
if type(TSM_APPHELPER_LOAD_DATA) == "function" then pcall(hooksecurefunc, "TSM_APPHELPER_LOAD_DATA", Feed)
else TSM_APPHELPER_LOAD_DATA = Feed end

-- One number of a thing in a part of it, written as TSM does, with 32 digits; nil when there is none.
local function Told(part, id, n)
	local f = feed[part]
	if not f then return end
	local a, b = f.data:find("{" .. id .. ",", 1, true)
	if not a then return end
	local line = f.data:sub(b + 1, (f.data:find("}", b, true) or b + 1) - 1)
	for v in line:gmatch("[^,]+") do
		n = n - 1
		if n == 0 then
			local low, high = tonumber(v:sub(-6), 32), #v > 6 and tonumber(v:sub(1, -7), 32) or 0
			v = low and low + (high or 0) * 2 ^ 30
			return v and v > 0 and v < 1e11 and v or nil
		end
	end
end

local function API() return TSM_API and TSM_API.GetCustomPriceValue and true or false end
function ns.HasTSM() return API() or feed.now ~= nil end

local function Ask(source, id)
	local ok, v = pcall(TSM_API.GetCustomPriceValue, source, "i:" .. id)
	return ok and type(v) == "number" and v > 0 and v < 1e11 and v or nil
end

local loaded, own = false, false -- own: TSM itself gives prices
local function Fetch(id)
	local v = API() and Ask("DBMinBuyout", id)
	local out = v and { v, true } or { API() and (Ask("DBRecent", id) or Ask("DBMarket", id) or Ask("DBRegionMarketAvg", id)) or nil, false }
	if out[1] then own = true
	elseif not own then
		v = Told("now", id, 1)
		out = v and { v, true } or { Told("now", id, 3) or Told("stat", id, 1) or Told("region", id, 1), false }
	end
	if out[1] then loaded = true end -- TSM has its prices; one without any has none anywhere
	return out
end

-- Whether TSM gave any price at all. Some logins it gives none; then a thing without a price is not "not for sale", it is just not known.
local probed
function ns.HasPrices()
	if not ns.HasTSM() then return false end
	if not loaded and probed ~= GetTime() then
		probed = GetTime()
		for _, id in ipairs({ 2589, 2592, 2770, 118, 4306, 2447, 14047, 2835 }) do -- what always stands at the auction house
			Fetch(id)
			if loaded then break end
		end
		if not loaded then ns.AskAgain() end
	end
	return loaded
end

-- copper for one, and whether it stands at the auction house now
function ns.Price(id)
	local mat = ns.MATS[id]
	if mat and mat[4] > 0 then return mat[4], true, true end
	if not ns.HasTSM() then return end
	-- Once here; after that RefreshPrices goes through all of them together, so it can be seen.
	if not prices[id] then
		prices[id] = Fetch(id)
		-- No price for anything yet: TSM is still reading them after the login, so it is asked again soon.
		if not loaded then ns.AskAgain() end
	end
	return prices[id][1], prices[id][2]
end
-- A few more tries by itself after the login, not for ever.
local tries, later = 0, false
function ns.AskAgain()
	if later or tries >= 15 then return end
	later, tries = true, tries + 1
	C_Timer.After(4, function() later = false ns.RefreshPrices() if not loaded then ns.AskAgain() end end)
end

-- All known prices once more, a few in each picture so the game does not stutter. ns.asking: how far it is, 0 to 1.
local last = 0
function ns.RefreshPrices()
	if ns.asking or not ns.HasTSM() then return end
	local ids, at, changed = {}, 0, 0
	for id in pairs(prices) do ids[#ids + 1] = id end
	last, ns.asking = GetTime(), 0
	local function step()
		for _ = 1, math.max(1, math.ceil(#ids / 40)) do
			at = at + 1
			local id = ids[at]
			if not id then break end
			local new, old = Fetch(id), prices[id]
			if new[1] ~= old[1] or new[2] ~= old[2] then changed = changed + 1 end
			prices[id] = new
		end
		if at < #ids then
			ns.asking = at / #ids
			C_Timer.After(0.03, step)
		else
			ns.asking, ns.refreshed = nil, { GetTime(), changed }
			ns.Changed()
		end
		if ns.ShowPrices then ns.ShowPrices() end
	end
	step()
end
-- By itself once a minute, only while the list is on the screen.
function ns.KeepPrices() if GetTime() - last >= 60 then ns.RefreshPrices() end end
function ns.FreshPrices() tries = 0 ns.RefreshPrices() end
function ns.WaitingForTSM() return later end

---------------------------------------------------------------
-- Things anyone can use
---------------------------------------------------------------
-- The item's own window says what it asks for. Anything but a level (a profession, a reputation, a rank) is not for this list.
-- true: free to use, false: not, nil: the game has not sent the item yet.
local waiting = {}
local function ReadNeeds(id)
	local ok, data = pcall(C_TooltipInfo.GetItemByID, id)
	if not ok or not data or not data.lines or #data.lines < 2 then return end
	local start = (ITEM_REQ_SKILL or "Requires %s"):match("^(.-)%s*%%") -- "Requires"
	local level = (ITEM_MIN_LEVEL or "Requires Level %d"):match("^(.-)%s*%%")
	if not start or start == "" then return true end
	for _, line in ipairs(data.lines) do
		local text = line.leftText
		if ns.Hidden(text) then return end
		if type(text) == "string" then
			text = text:gsub("|c%x%x%x%x%x%x%x%x", ""):gsub("|r", "")
			if text:sub(1, #start) == start and text:sub(1, #level) ~= level then return false end
		end
	end
	return true
end

function ns.Free(id)
	if not C_TooltipInfo or not C_TooltipInfo.GetItemByID then return true end
	local known = ns.db.free[id]
	if known ~= nil then return known end
	if C_Item.IsItemDataCachedByID and not C_Item.IsItemDataCachedByID(id) then
		if not waiting[id] then
			waiting[id] = true
			C_Item.RequestLoadItemDataByID(id)
		end
		return
	end
	known = ReadNeeds(id)
	if known ~= nil then ns.db.free[id] = known end
	return known
end

---------------------------------------------------------------
-- Events
---------------------------------------------------------------
local queued
function ns.Changed()
	ns.plan = nil
	ns.ForgetWorth()
	if queued then return end
	queued = true
	C_Timer.After(0.1, function()
		queued = nil
		if ns.Refresh then ns.Refresh() end
	end)
end

local told
local function Remind()
	if not ns.db.remind or not IsResting() or InCombatLockdown() then return end
	if told and GetTime() - told < 900 then return end
	local plan = ns.GetPlan(ns.Me())
	if plan.missing == 0 then return end
	told = GetTime()
	ns.Say(("%d things to buy, about %s. |cffffd100/shop|r"):format(plan.missing, ns.Money(plan.cost)))
end

local saw
local function See() -- many events at once, one look
	if saw then return end
	saw = true
	C_Timer.After(0.3, function() saw = nil Remember() ns.Changed() end)
end

local handlers = {}
function handlers.ADDON_LOADED(name)
	if name ~= ADDON then return end
	BukLasuShoppingDB = BukLasuShoppingDB or {}
	ns.db = BukLasuShoppingDB
	for k, v in pairs(DEFAULTS) do
		if type(ns.db[k]) ~= type(v) then ns.db[k] = type(v) == "table" and {} or v end
	end
	-- Nothing can be taken off the list any more (only a whole part with its tick, "#"): what an older version hid comes back.
	for _, all in ipairs({ ns.db.chars, ns.db.looks }) do
		for _, one in pairs(all) do
			for key in pairs(type(one) == "table" and one.hide or {}) do if type(key) ~= "string" or key:sub(1, 1) ~= "#" then one.hide[key] = nil end end
		end
	end
	-- A new version of the game may ask for other things.
	local build = GetBuildInfo and select(2, GetBuildInfo()) or ""
	if ns.db.freeBuild ~= build then ns.db.free, ns.db.freeBuild = {}, build end
end

function handlers.PLAYER_LOGIN()
	C_Timer.After(6, function() if ns.db and not InCombatLockdown() then ns.AskCheapUpgrades() end end)
	local name = UnitName("player")
	local realm = GetRealmName()
	if not realm or realm == "" then realm = select(2, UnitFullName("player")) or "" end
	local _, class = UnitClass("player")
	ns.me = UnitGUID("player")
	if not ns.me or ns.Hidden(ns.me) then ns.me = name .. "-" .. realm end
	local me = ns.db.chars[ns.me] or {}
	ns.db.chars[ns.me] = me
	me.name, me.realm, me.class, me.level = name, realm, class, UnitLevel("player")
	for _, k in ipairs({ "bought", "counts", "worn", "want", "hide", "pick", "skip" }) do me[k] = me[k] or {} end
	for key, c in pairs(ns.db.chars) do c.key = key end
	ns.view, ns.ahead = ns.me, 0
	Remember()
	ns.CreateIcon()
	if ns.db.bar then ns.ShowBar(true) end
	C_Timer.After(12, Remind)
	C_Timer.After(5, ns.WatchTalentPlan)
end

function handlers.PLAYER_LEVEL_UP(level)
	local me = ns.Me()
	if not me then return end
	local before = {}
	for _, row in ipairs(ns.GetPlan(me).rows) do if row.id then before[row.id] = true end end
	me.level = level
	ns.Changed()
	C_Timer.After(3, function()
		local new = {}
		for _, row in ipairs(ns.GetPlan(me).rows) do
			if row.id and row.missing > 0 and not row.skip and not before[row.id] then new[#new + 1] = row.name end
		end
		if #new > 0 and ns.db.remind then ns.Say(("Level %d: new on the list: %s"):format(level, table.concat(new, ", "))) end
	end)
end

local arrived
function handlers.ITEM_DATA_LOAD_RESULT(id, ok)
	if not waiting[id] then return end
	waiting[id] = nil
	if not ok then ns.db.free[id] = false end -- the game does not know it
	if arrived then return end
	arrived = true
	C_Timer.After(0.3, function() arrived = nil ns.Changed() end)
end

handlers.BAG_UPDATE_DELAYED = See
handlers.PLAYER_EQUIPMENT_CHANGED = See
handlers.PLAYERBANKSLOTS_CHANGED = See
handlers.PLAYER_MONEY = See
handlers.SKILL_LINES_CHANGED = See
handlers.SPELLS_CHANGED = function() if ns.RefreshRotation then ns.RefreshRotation() end ns.Changed() end
handlers.TRAIT_CONFIG_UPDATED = function() ns.Changed() end
handlers.ACTIONBAR_SLOT_CHANGED = handlers.TRAIT_CONFIG_UPDATED
handlers.UPDATE_BONUS_ACTIONBAR = handlers.TRAIT_CONFIG_UPDATED
handlers.UPDATE_BINDINGS = handlers.TRAIT_CONFIG_UPDATED
handlers.ACTIVE_TALENT_GROUP_CHANGED = function() C_Timer.After(1.5, function() if not InCombatLockdown() then ns.FollowSpec() end end) end
handlers.PLAYER_TALENT_UPDATE = handlers.TRAIT_CONFIG_UPDATED
handlers.PLAYER_UPDATE_RESTING = function() C_Timer.After(2, Remind) end

function handlers.AUCTION_HOUSE_SHOW()
	ns.atHouse = true
	ns.FreshPrices()
	if ns.db.auto then ns.Open("shop") end
	ns.Changed()
end
function handlers.AUCTION_HOUSE_CLOSED()
	ns.atHouse = false
end

ns.handlers = handlers
local events = CreateFrame("Frame")
events:SetScript("OnEvent", function(_, event, ...)
	if event ~= "ADDON_LOADED" and not ns.me and event ~= "PLAYER_LOGIN" then return end
	handlers[event](...)
end)
function ns.Listen() for event in pairs(handlers) do pcall(events.RegisterEvent, events, event) end end
events:RegisterEvent("ADDON_LOADED")
events:RegisterEvent("PLAYER_LOGIN")

---------------------------------------------------------------
-- Words
---------------------------------------------------------------
function ns.Money(c)
	if not c then return "|cff8c887f-|r" end
	c = math.floor(c + 0.5)
	local g, s = math.floor(c / 10000), math.floor(c / 100) % 100
	local out = {}
	if g > 0 then out[#out + 1] = ("%d|cffffd100g|r"):format(g) end
	if s > 0 and g < 100 then out[#out + 1] = ("%d|cffc7c7cfs|r"):format(s) end
	if g == 0 and s < 10 and c % 100 > 0 then out[#out + 1] = ("%d|cffeda55fc|r"):format(c % 100) end
	if #out == 0 then return "0|cffeda55fc|r" end
	return table.concat(out, " ")
end

function ns.ClassColor(class, text)
	local c = RAID_CLASS_COLORS and RAID_CLASS_COLORS[class]
	if not c then return text end
	return ("|cff%02x%02x%02x%s|r"):format(c.r * 255, c.g * 255, c.b * 255, text)
end
