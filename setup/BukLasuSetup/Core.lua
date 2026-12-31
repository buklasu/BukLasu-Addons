-- One character is the main one. A new character is offered, once, a copy of its addon
-- list, game options, windows and interface, and is on its own from then on. Others are
-- never asked; the menu copies whenever the player wants it.
-- Skills, action bar contents, key bindings and macros are never touched.
local ADDON, ns = ...

local MAIN_NAME = "^Taxiportal"   -- picked by itself the first time
local MAX_LEVEL = 60
local NEW_LEVEL = 10   -- up to here a character counts as new

-- Addons that only make sense for some classes.
local ONLY = {
	PortalShopV2 = { MAGE = true },
	HazuulsForeverPortalService = { MAGE = true },
	GoldGuideRogue = { ROGUE = true },
	RogueForeverPersonalResourceExpanded = { ROGUE = true },
	UltimateRogue = { ROGUE = true },
	UltimateCombat = { ROGUE = true },
	PoisonUp_Forever = { ROGUE = true },
}
-- Off even for their own class, unless the main character has them on.
local FOLLOW_MAIN = { HazuulsForeverPortalService = true }
-- Modules named after a class: the own one on, the others off.
local MODULES = { "^AllClassPlan_(%u%l+)$", "^GearQuestForever_(%u+)$" }
local CLASSES = { DRUID = 1, HUNTER = 1, MAGE = 1, PALADIN = 1, PRIEST = 1, ROGUE = 1, SHAMAN = 1, WARLOCK = 1, WARRIOR = 1 }
-- Useful only while leveling.
local LEVELING = { RXPGuides = true }
-- Never switched by this addon.
local KEEP = { [ADDON] = true, EllesmereUI = true }

local CVARS = {
	"SoftTargetFriend", "cooldownViewerEnabled", "enableMultiActionBars", "questPOI",
	"showQuestDifficultyColor", "showQuestLevel", "raidFramesDisplayClassColor", "raidFramesHealthText",
	"nameplateSelectedScale", "nameplateMaxDistance", "nameplateMinScale", "nameplateMaxScale",
	"nameplateShowDebuffsOnFriendly", "nameplateMinAlpha", "nameplateMaxAlpha",
	"nameplateMinAlphaDistance", "nameplateMaxAlphaDistance", "nameplateTargetBehindMaxDistance",
}
local CHANNEL = "world"

local db, char, me, class

function ns.Say(text) print("|cffffd100BukLasu:|r " .. text) end

function ns.Copy(t)
	if type(t) ~= "table" then return t end
	local out = {}
	for k, v in pairs(t) do out[k] = ns.Copy(v) end
	return out
end

-- ConsolePort is only installed on the Deck.
local function onDeck()
	for i = 1, C_AddOns.GetNumAddOns() do
		if (C_AddOns.GetAddOnInfo(i) or ""):find("ConsolePort", 1, true) then return true end
	end
	return false
end

function ns.IsMain() return db.main ~= nil and db.main.guid == me end

---------------------------------------------------------------
-- The addon list
---------------------------------------------------------------
local function isOn(name) return C_AddOns.GetAddOnEnableState(name, me) > 0 end

local function turn(name, on)
	if on then C_AddOns.EnableAddOn(name, me) else C_AddOns.DisableAddOn(name, me) end
end

local function moduleClass(name)
	for _, pattern in ipairs(MODULES) do
		local c = name:match(pattern)
		c = c and c:upper()
		if c and CLASSES[c] then return c end
	end
end

local function ruled(name)
	return KEEP[name] or LEVELING[name] or moduleClass(name) or (ONLY[name] and not FOLLOW_MAIN[name])
end

-- true, false, or nil for "leave it as it is".
local function wanted(name)
	if KEEP[name] then return nil end
	local c = moduleClass(name)
	if c then return c == class end
	if LEVELING[name] then return UnitLevel("player") < MAX_LEVEL end
	if ONLY[name] and not ONLY[name][class] then return false end
	if ONLY[name] and not FOLLOW_MAIN[name] then return true end
	return db.main.addons[name]
end

local function eachAddon(fn)
	for i = 1, C_AddOns.GetNumAddOns() do
		local name = C_AddOns.GetAddOnInfo(i)
		if name and not name:find("^Blizzard_") then fn(name) end
	end
end

-- EllesmereUI's debug mode switches everything else off for a while.
local function debugging()
	local t = type(EllesmereUIDB) == "table" and EllesmereUIDB.debugAddOns
	return type(t) == "table" and t[me] ~= nil
end

-- A character without its own entry for an addon follows the others: switching
-- PortalShop off on one of them switched it off on the mage too. So the addons a
-- copy has switched are numbered, and a character that has not seen the newest
-- number yet gets back what it had.
local function note()
	char.own = {}
	eachAddon(function(name) char.own[name] = isOn(name) end)
	char.seen = db.touch.n
end

local function touched(names)
	db.touch.n = db.touch.n + 1
	for name in pairs(names) do db.touch.names[name] = db.touch.n end
end

local function bringBack()
	local count = 0
	for name, n in pairs(db.touch.names) do
		local had = char.own and char.own[name]
		if had ~= nil and n > (char.seen or 0) and C_AddOns.DoesAddOnExist(name) and isOn(name) ~= had then
			turn(name, had)
			count = count + 1
		end
	end
	if count > 0 then C_AddOns.SaveAddOns() end
	return count
end

---------------------------------------------------------------
-- What the main character has
---------------------------------------------------------------
local function remember()
	if debugging() then return end
	local main = db.main or {}
	main.guid, main.name = me, UnitName("player")
	main.addons, main.cvars, main.sign = {}, {}, nil
	eachAddon(function(name)
		if not ruled(name) then main.addons[name] = isOn(name) end
	end)
	for _, name in ipairs(CVARS) do main.cvars[name] = C_CVar.GetCVar(name) end
	main.version = C_AddOns.GetAddOnMetadata(ADDON, "Version")
	main.channel = (GetChannelName(CHANNEL) or 0) > 0
	db.main = main
	ns.RememberCopies(main)
end

---------------------------------------------------------------
-- Copying it here
---------------------------------------------------------------
-- Returns how many things changed.
local function apply()
	local before = { addons = {}, cvars = {}, layout = ns.LayoutName(), layoutText = ns.LayoutText(), pad = ns.PadBars() }
	local count = 0
	eachAddon(function(name)
		local want = wanted(name)
		if want ~= nil and want ~= isOn(name) then
			before.addons[name] = not want
			turn(name, want)
			count = count + 1
		end
	end)
	if count > 0 then
		touched(before.addons)
		C_AddOns.SaveAddOns()
	end
	for name, value in pairs(db.main.cvars) do
		local now = C_CVar.GetCVar(name)
		if now ~= nil and now ~= value then
			before.cvars[name] = now
			pcall(C_CVar.SetCVar, name, value)
			count = count + 1
		end
	end
	if db.main.channel and (GetChannelName(CHANNEL) or 0) == 0 and JoinPermanentChannel then
		pcall(JoinPermanentChannel, CHANNEL)
		if ChatFrame_AddChannel then pcall(ChatFrame_AddChannel, DEFAULT_CHAT_FRAME, CHANNEL) end
	end
	if ns.ApplyLayout(db.main.layout) or ns.OwnLayout() then count = count + 1 end
	if ns.GivePadBars(db.main.pad) then count = count + 1 end
	ns.HidePadExp()
	char.asked = nil
	char.done, char.off = true, nil
	char.before = before
	note()
	return count
end

-- These two run on the question's button, which reloads right after them.
function ns.CopyFromMain()
	if InCombatLockdown() then return ns.Say("wait until combat ends") end
	if not db.main or ns.IsMain() then return end
	apply()
	char.todo = "copy"
end

function ns.CanUndo() return char.before ~= nil or char.copiesBefore ~= nil end

function ns.Undo()
	if InCombatLockdown() then return ns.Say("wait until combat ends") end
	local b = char.before
	if b then
		for name, on in pairs(b.addons) do
			if C_AddOns.DoesAddOnExist(name) then turn(name, on) end
		end
		touched(b.addons)
		C_AddOns.SaveAddOns()
		for name, value in pairs(b.cvars) do pcall(C_CVar.SetCVar, name, value) end
		ns.RestoreLayout(b.layout, b.layoutText)
		ns.GivePadBars(b.pad)
	end
	char.before, char.done = nil, true
	char.todo = char.copiesBefore and "undo" or nil
	note()
end

function ns.MakeMain()
	if InCombatLockdown() then return ns.Say("wait until combat ends") end
	db.main = nil
	char.done = true
	remember()
	ns.RememberLayout(db.main)
	ns.Say("new characters start like this one from now on")
end

---------------------------------------------------------------
-- Start and end of a session
---------------------------------------------------------------
-- Everything waits until combat ends.
local pending
local frame = CreateFrame("Frame")
local function calm(fn)
	if InCombatLockdown() then
		pending = fn
		frame:RegisterEvent("PLAYER_REGEN_ENABLED")
	else
		fn()
	end
end

local function atLogin()
	if debugging() then return end
	local back = bringBack()
	if not db.main and (UnitName("player") or ""):find(MAIN_NAME) then remember() end
	if not db.main then
		return ns.Say("log in to your main character once, or make this one the main in the BukLasu window at the map")
	end
	if ns.IsMain() then
		char.done = true
		remember()
		ns.RememberLayout(db.main)
	else
		if not char.done and UnitLevel("player") <= NEW_LEVEL then
			-- Until it is answered; both answers are for good.
			ns.Ask("Start this new character like " .. (db.main.name or "the main one") .. "?", "Yes, take it", apply, "No, thanks", function()
				char.done = true
				note()
			end)
		else
			char.done = true   -- one that was already played is never asked: the menu copies when he wants it
		end
		if char.done then
			ns.HidePadExp()
			ns.OwnLayout()   -- quietly: the game turns a layout on by itself, no reload needed
		end
	end
	note()
	if back > 0 then ns.Say("another character had switched some addons here, they are back after the next reload") end
end

frame:RegisterEvent("ADDON_LOADED")
frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_LOGOUT")
frame:SetScript("OnEvent", function(self, event, name)
	if event == "ADDON_LOADED" then
		if name == ADDON then
			BukLasuSetupDB = BukLasuSetupDB or {}
			BukLasuSetupCharDB = BukLasuSetupCharDB or {}
			db, char = BukLasuSetupDB, BukLasuSetupCharDB
			ns.deck = onDeck()
			if ns.deck then
				db.deck, char.deck = db.deck or {}, char.deck or {}
				db, char = db.deck, char.deck
			end
			db.icon = db.icon or {}
			db.touch = db.touch or { n = 0, names = {} }
			-- Set up by an older version: no second start, only its own copies.
			if char.sign or char.layoutDone then char.done = true end
			char.sign, char.layoutDone = nil, nil
			ns.db, ns.char = db, char
			ns.LoadTables()
			ns.TidyProfiles()
		elseif db then
			ns.TablesOf(name)
		end
	elseif event == "PLAYER_LOGIN" then
		self:UnregisterEvent("ADDON_LOADED")
		me = UnitGUID("player")
		class = select(2, UnitClass("player"))
		ns.CreateIcon()
		C_Timer.After(8, function() calm(atLogin) end)
	elseif event == "PLAYER_REGEN_ENABLED" then
		self:UnregisterEvent(event)
		local fn = pending
		pending = nil
		if fn then fn() end
	elseif event == "PLAYER_LOGOUT" and me and not debugging() then
		note()
		ns.SaveTables()
		if ns.IsMain() then remember() end
	end
end)
