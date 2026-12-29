-- One character is the main one. Its addon list, game options and Edit Mode
-- layout are remembered, and every other character gets them once, at login.
-- Skills, action bar contents, key bindings and macros are never touched.
local ADDON = ...

local MAIN_NAME = "^Taxiportal"   -- picked by itself the first time
-- The game can share Edit Mode layouts between computers, so the PC and the
-- Steam Deck each have their own name, and their own memory in the settings.
local LAYOUTS = { pc = "BukLasu", deck = "BukLasu Deck" }
local MAX_LEVEL = 60
local MAX_ACCOUNT_LAYOUTS = 5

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
-- Off even for their own class, unless switched on by hand.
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

local db, char, me, class, LAYOUT, OTHER_LAYOUT

local function say(text) print("|cffffd100BukLasu Setup:|r " .. text) end

-- ConsolePort is only installed on the Deck.
local function onDeck()
	for i = 1, C_AddOns.GetNumAddOns() do
		if (C_AddOns.GetAddOnInfo(i) or ""):find("ConsolePort", 1, true) then return true end
	end
	return false
end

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

local function ownClassAddon(name)
	return moduleClass(name) == class or (ONLY[name] and ONLY[name][class]) or false
end

-- A character without its own entry for an addon follows the others: switching
-- PortalShop off on one of them switched it off on the mage too. So every
-- character keeps a note of its class addons, and gets back the ones it lost.
local function noteOwn()
	char.own = {}
	eachAddon(function(name)
		if ownClassAddon(name) then char.own[name] = isOn(name) end
	end)
end

local function bringBack()
	local count = 0
	for name, on in pairs(char.own or {}) do
		if on and C_AddOns.DoesAddOnExist(name) and not isOn(name) then
			turn(name, true)
			count = count + 1
		end
	end
	if count > 0 then C_AddOns.SaveAddOns() end
	return count
end

-- EllesmereUI's debug mode switches everything else off for a while.
local function debugging()
	local t = type(EllesmereUIDB) == "table" and EllesmereUIDB.debugAddOns
	return type(t) == "table" and t[me] ~= nil
end

local function sign(main)
	local keys, out = {}, {}
	for name, on in pairs(main.addons) do keys[#keys + 1] = "a:" .. name .. "=" .. tostring(on) end
	for name, value in pairs(main.cvars) do keys[#keys + 1] = "c:" .. name .. "=" .. value end
	table.sort(keys)
	for i, k in ipairs(keys) do out[i] = k end
	return table.concat(out, ";")
end

local function remember()
	if debugging() then return end
	local main = db.main or {}
	main.guid, main.name = me, UnitName("player")
	main.addons, main.cvars = {}, {}
	eachAddon(function(name)
		if not ruled(name) then main.addons[name] = isOn(name) end
	end)
	for _, name in ipairs(CVARS) do main.cvars[name] = C_CVar.GetCVar(name) end
	main.channel = (GetChannelName(CHANNEL) or 0) > 0
	db.main = main
	main.sign = sign(main)
end

local function rememberLayout()
	if not (EllesmereUI and EllesmereUI.EditModeLayoutsForSave and C_EditMode.ConvertLayoutInfoToString) then return end
	local info, presets = EllesmereUI.EditModeLayoutsForSave()
	local active = info and info.layouts[info.activeLayout]
	if not active or info.activeLayout <= presets or active.layoutName == OTHER_LAYOUT then return end
	local ok, text = pcall(C_EditMode.ConvertLayoutInfoToString, active)
	if ok and type(text) == "string" and text ~= "" then db.main.layout = text end
end

local function activeLayoutName()
	local info = EllesmereUI and EllesmereUI.EditModeLayoutsForSave and EllesmereUI.EditModeLayoutsForSave()
	local active = info and info.layouts[info.activeLayout]
	return active and active.layoutName
end

local function applyLayout()
	if not db.main.layout or not (EllesmereUI and EllesmereUI.ApplyPresetEditMode) then return end
	local info, presets = EllesmereUI.EditModeLayoutsForSave()
	if not info then return end
	local count, has = 0, false
	for i = presets + 1, #info.layouts do
		local l = info.layouts[i]
		if l.layoutType == Enum.EditModeLayoutType.Account then
			count = count + 1
			has = has or l.layoutName == LAYOUT
		end
	end
	if count >= MAX_ACCOUNT_LAYOUTS and not has then
		say("no room for the window layout: delete one account layout in Edit Mode, then type /bsetup apply")
		return
	end
	local ok, done = pcall(EllesmereUI.ApplyPresetEditMode, db.main.layout, LAYOUT)
	return ok and done
end

-- The other device's layout came along with the character: back to this one's.
local function ownLayout()
	if not char.layoutDone or activeLayoutName() ~= OTHER_LAYOUT then return end
	local info = EllesmereUI.EditModeLayoutsForSave()
	for i, l in ipairs(info.layouts) do
		if l.layoutName == LAYOUT then return (pcall(C_EditMode.SetActiveLayout, i)) end
	end
	return applyLayout()
end

local box
local function askReload(text)
	if not box then
		box = CreateFrame("Frame", "BukLasuSetupBox", UIParent, "BackdropTemplate")
		box:SetSize(420, 130)
		box:SetPoint("CENTER", 0, 160)
		box:SetFrameStrata("DIALOG")
		box:SetBackdrop({ bgFile = "Interface\\DialogFrame\\UI-DialogBox-Background-Dark",
			edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Border", tile = true, tileSize = 32, edgeSize = 32,
			insets = { left = 11, right = 11, top = 11, bottom = 11 } })
		box.text = box:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
		box.text:SetPoint("TOP", 0, -28)
		box.text:SetWidth(370)
		local go = CreateFrame("Button", nil, box, "UIPanelButtonTemplate")
		go:SetSize(150, 28)
		go:SetPoint("BOTTOMRIGHT", box, "BOTTOM", -6, 22)
		go:SetText("Reload now")
		go:SetScript("OnClick", function() ReloadUI() end)
		local later = CreateFrame("Button", nil, box, "UIPanelButtonTemplate")
		later:SetSize(150, 28)
		later:SetPoint("BOTTOMLEFT", box, "BOTTOM", 6, 22)
		later:SetText("Later")
		later:SetScript("OnClick", function() box:Hide() end)
	end
	box.text:SetText(text)
	box:Show()
end

-- withLayout: also put the main character's window layout in.
local function apply(withLayout)
	local before = { addons = {}, cvars = {}, layout = activeLayoutName() }
	local changed = 0
	eachAddon(function(name)
		local want = wanted(name)
		if want ~= nil and want ~= isOn(name) then
			before.addons[name] = not want
			turn(name, want)
			changed = changed + 1
		end
	end)
	if changed > 0 then C_AddOns.SaveAddOns() end
	local isMain = db.main.guid == me
	if not isMain then
		for name, value in pairs(db.main.cvars) do
			local now = C_CVar.GetCVar(name)
			if now ~= nil and now ~= value then
				before.cvars[name] = now
				pcall(C_CVar.SetCVar, name, value)
				changed = changed + 1
			end
		end
		if db.main.channel and (GetChannelName(CHANNEL) or 0) == 0 and JoinPermanentChannel then
			pcall(JoinPermanentChannel, CHANNEL)
			if ChatFrame_AddChannel then pcall(ChatFrame_AddChannel, DEFAULT_CHAT_FRAME, CHANNEL) end
		end
		if withLayout and applyLayout() then
			char.layoutDone = true
			changed = changed + 1
		end
	end
	char.sign, char.off = db.main.sign, nil
	noteOwn()
	if changed > 0 then
		char.before = before
		askReload(isMain and "Addons for other classes were switched off." or "Your settings from " .. (db.main.name or "the main character") .. " are ready.")
	end
	return changed
end

local function undo()
	local b = char.before
	if not b then return say("nothing to undo on this character") end
	for name, on in pairs(b.addons) do
		if C_AddOns.DoesAddOnExist(name) then turn(name, on) end
	end
	C_AddOns.SaveAddOns()
	for name, value in pairs(b.cvars) do pcall(C_CVar.SetCVar, name, value) end
	if b.layout and char.layoutDone and EllesmereUI and EllesmereUI.EditModeLayoutsForSave then
		local info = EllesmereUI.EditModeLayoutsForSave()
		for i, l in ipairs(info and info.layouts or {}) do
			if l.layoutName == b.layout then pcall(C_EditMode.SetActiveLayout, i) break end
		end
	end
	char.before, char.off = nil, true
	askReload("The previous settings are back. Setup leaves this character alone now.")
end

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
	if not db.main and (UnitName("player") or ""):find(MAIN_NAME) then remember() end
	if not db.main then return say("log in to your main character once, or type /bsetup main on it") end
	if db.main.guid == me then
		remember()
		rememberLayout()
	end
	if debugging() then return end
	local back = bringBack()
	noteOwn()
	if back > 0 then askReload("Addons of this class were switched off by another character. They are on again.") end
	if char.off then return end
	if char.sign ~= db.main.sign and apply(not char.layoutDone) > 0 then return end
	if db.main.guid ~= me and ownLayout() then askReload("The window layout of this device is back.") end
end

frame:RegisterEvent("PLAYER_LOGIN")
frame:RegisterEvent("PLAYER_LOGOUT")
frame:SetScript("OnEvent", function(self, event)
	if event == "PLAYER_LOGIN" then
		BukLasuSetupDB = BukLasuSetupDB or {}
		BukLasuSetupCharDB = BukLasuSetupCharDB or {}
		db, char = BukLasuSetupDB, BukLasuSetupCharDB
		LAYOUT, OTHER_LAYOUT = LAYOUTS.pc, LAYOUTS.deck
		if onDeck() then
			db.deck, char.deck = db.deck or {}, char.deck or {}
			db, char = db.deck, char.deck
			LAYOUT, OTHER_LAYOUT = LAYOUTS.deck, LAYOUTS.pc
		end
		me = UnitGUID("player")
		class = select(2, UnitClass("player"))
		C_Timer.After(8, function() calm(atLogin) end)
	elseif event == "PLAYER_REGEN_ENABLED" then
		self:UnregisterEvent(event)
		local fn = pending
		pending = nil
		if fn then fn() end
	elseif event == "PLAYER_LOGOUT" then
		if char and not debugging() then noteOwn() end
		-- The latest choices of the main character.
		if db and db.main and db.main.guid == me then
			remember()
			char.sign = db.main.sign
		end
	end
end)

SLASH_BUKLASUSETUP1 = "/bsetup"
SlashCmdList.BUKLASUSETUP = function(msg)
	msg = (msg or ""):lower():match("^%s*(%S*)")
	if msg == "main" then
		calm(function()
			db.main = nil
			remember()
			rememberLayout()
			char.sign, char.off = db.main.sign, nil
			say("this is the main character now, the others will follow it")
		end)
	elseif msg == "apply" then
		if not db.main then return say("no main character yet") end
		calm(function() if apply(true) == 0 then say("everything already matches") end end)
	elseif msg == "undo" then
		calm(undo)
	else
		say("main character: " .. (db.main and db.main.name or "none") .. (LAYOUT == LAYOUTS.deck and " (Steam Deck)" or " (PC)"))
		print("/bsetup apply - copy the main character's settings here again")
		print("/bsetup undo - bring this character's previous settings back")
		print("/bsetup main - make this character the main one")
	end
end
