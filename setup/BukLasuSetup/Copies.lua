-- Every character's own copy of the interface: an EllesmereUI profile of its own
-- ("BukLasu - Name"), and its own window sizes, map and frame looks. Those are kept
-- for the whole account by their addons, so they are swapped here at every login.
local _, ns = ...

---------------------------------------------------------------
-- BukLasu Windows and BukLasu Ellesmere
---------------------------------------------------------------
-- parts: only these belong to the character; nil: all but skip.
local TABLES = {
	BukLasuWindows = { global = "BukLasuWindowsDB", skip = { log = true } },
	BukLasuEllesmere = { global = "BukLasuEllesmereDB", parts = { "map", "bars", "styles" } },
}
local swapped = {}

local function take(t, live)
	local out = {}
	if t.parts then
		for _, key in ipairs(t.parts) do out[key] = ns.Copy(live[key]) end
	else
		for key, value in pairs(live) do if not t.skip[key] then out[key] = ns.Copy(value) end end
	end
	return out
end

local function give(t, live, saved)
	if t.parts then
		for _, key in ipairs(t.parts) do live[key] = ns.Copy(saved[key]) end
	else
		for key in pairs(live) do if not t.skip[key] then live[key] = nil end end
		for key, value in pairs(saved) do live[key] = ns.Copy(value) end
	end
end

-- Runs before the addon reads its settings at PLAYER_LOGIN.
function ns.TablesOf(name)
	local t = TABLES[name]
	if not t or swapped[name] then return end
	swapped[name] = true
	local mine = ns.char.tables and ns.char.tables[name]
	-- Everything was shared until now, so what is there is the main character's.
	if ns.db.main and type(_G[t.global]) == "table" then
		ns.db.main.tables = ns.db.main.tables or {}
		ns.db.main.tables[name] = ns.db.main.tables[name] or take(t, _G[t.global])
	end
	local main = ns.db.main and ns.db.main.tables and ns.db.main.tables[name]
	if ns.todo == "copy" and main then mine = main end
	if ns.todo == "undo" then mine = ns.char.copiesBefore.tables[name] or mine end
	mine = mine or main
	if not mine then return end   -- nothing kept yet: what the addon has now is the start
	if type(_G[t.global]) ~= "table" then _G[t.global] = {} end
	give(t, _G[t.global], mine)
end

function ns.LoadTables()
	local char = ns.char
	ns.todo, char.todo = char.todo, nil
	if ns.todo == "undo" and not char.copiesBefore then ns.todo = nil end
	if ns.todo == "copy" then
		char.copiesBefore = { tables = ns.Copy(char.tables or {}) }
	end
	for name in pairs(TABLES) do
		if C_AddOns.IsAddOnLoaded(name) then ns.TablesOf(name) end
	end
end

local function current()
	local out = {}
	for name, t in pairs(TABLES) do
		local live = _G[t.global]
		if swapped[name] and type(live) == "table" then out[name] = take(t, live) end
	end
	return out
end

function ns.SaveTables()
	local tables = ns.char.tables or {}
	for name, saved in pairs(current()) do tables[name] = saved end   -- an addon that is off keeps its last
	ns.char.tables = tables
	local EUI = EllesmereUI
	if ns.char.profile and EUI and EUI.GetActiveProfileName then ns.char.profile = EUI.GetActiveProfileName() end
end

function ns.RememberCopies(main)
	main.tables = main.tables or {}
	for name, saved in pairs(current()) do main.tables[name] = saved end
	main.pad = ns.PadBars() or main.pad
	local EUI = EllesmereUI
	if EUI and EUI.GetActiveProfileName then main.profile = EUI.GetActiveProfileName() end
end

---------------------------------------------------------------
-- Console Port's bars: kept for each character by Console Port itself, so they are
-- copied once. Only their look and places, not the spells on them.
---------------------------------------------------------------
local BARS, PARTS = "ConsolePortEdited_Bar", { "ConsolePort_BarLayout", "ConsolePort_BarDB" }

-- Raw: Console Port's table answers with its default for what is not set, and then a
-- character that never touched a setting looks the same as one that has it set.
local function same(a, b)
	if type(a) ~= "table" or type(b) ~= "table" then return a == b end
	for k, v in pairs(a) do if not same(v, rawget(b, k)) then return false end end
	for k in pairs(b) do if rawget(a, k) == nil then return false end end
	return true
end

function ns.PadBars()
	if not C_AddOns.IsAddOnLoaded(BARS) then return end
	local out = {}
	for _, name in ipairs(PARTS) do
		if type(_G[name]) == "table" then out[name] = ns.Copy(_G[name]) end
	end
	return out
end

-- Returns true when something changed; it shows after a reload.
function ns.GivePadBars(bars)
	if not bars or not C_AddOns.IsAddOnLoaded(BARS) then return false end
	ns.char.pad = true
	local changed = false
	for _, name in ipairs(PARTS) do
		local live, new = _G[name], bars[name]
		if new and not same(live, new) then
			changed = true
			if type(live) ~= "table" then live = {} _G[name] = live end
			for k in pairs(live) do live[k] = nil end   -- Console Port holds on to this very table
			for k, v in pairs(new) do live[k] = ns.Copy(v) end
		end
	end
	return changed
end

-- Console Port's experience bar is off on the Deck, the experience is at the map. Once
-- for each character, and not where the player has chosen himself. Shows at once.
function ns.HidePadExp()
	if not ns.deck or ns.char.padExp or not C_AddOns.IsAddOnLoaded(BARS) then return end
	ns.char.padExp = true
	local live = ConsolePort_BarDB
	if type(live) ~= "table" or rawget(live, "enableXPBar") ~= nil then return end
	live.enableXPBar = false
	local bar = ConsolePortWatchbar
	if bar and bar.ToggleXPBar then pcall(bar.ToggleXPBar, bar, false) end
end

---------------------------------------------------------------
-- The EllesmereUI profile
---------------------------------------------------------------
-- Before the map is built. EllesmereUI shows only the buttons on its list beside the
-- map and puts the rest in a group, which the Deck hides. A button the player grouped
-- himself is stored as false and stays so.
local BUTTON = "LibDBIcon10_BukLasuSetup"
function ns.TidyProfiles()
	local store = EllesmereUIDB
	for name, profile in pairs(type(store) == "table" and type(store.profiles) == "table" and store.profiles or {}) do
		local addons = type(profile) == "table" and profile.addons
		if type(addons) == "table" and (name == "BukLasu" or name:sub(1, 10) == "BukLasu - ") then
			local map = type(addons.EllesmereUIMinimap) == "table" and addons.EllesmereUIMinimap.minimap
			if type(map) == "table" then
				if type(map.ungroupedButtons) ~= "table" then map.ungroupedButtons = {} end
				if map.ungroupedButtons[BUTTON] == nil then map.ungroupedButtons[BUTTON] = 6 end
			end
			-- On the Deck Console Port has the bars; EllesmereUI's are all off but this one,
			-- which a mage never sees. Once only, it can be put back on.
			if ns.deck and not ns.db.stance then
				local bars = type(addons.EllesmereUIActionBars) == "table" and addons.EllesmereUIActionBars.bars
				if type(bars) == "table" then
					if type(bars.StanceBar) ~= "table" then bars.StanceBar = {} end
					bars.StanceBar.barVisibility, bars.StanceBar.alwaysHidden = "never", true
				end
			end
		end
	end
	if ns.deck then ns.db.stance = true end
end

local EUI = EllesmereUI
if not (EUI and EUI.PreSeedSpecProfile and EUI.CharEntry) then return end

-- BukLasu Ellesmere before 0.3.1 only knows the one profile it made.
local function lookIsReady()
	if not C_AddOns.IsAddOnLoaded("BukLasuEllesmere") then return true end
	local a, b, c = (C_AddOns.GetAddOnMetadata("BukLasuEllesmere", "Version") or ""):match("(%d+)%.(%d+)%.(%d+)")
	return a ~= nil and a * 10000 + b * 100 + c >= 301
end

local function freeName(profiles)
	local first, last = UnitName("player")
	local name = "BukLasu - " .. (first or "?")
	if type(last) == "string" and last ~= "" then name = name .. " " .. last end
	local try, n = name, 1
	while profiles[try] do n = n + 1 try = name .. " " .. n end
	return try
end

local function newCopy(store, from, name)
	local copy = ns.Copy(store.profiles[from])
	copy._importEstablishPending, copy._abSpellsImported = nil, nil
	store.profiles[name] = copy
	local spells = store.spellAssignments
	if spells and type(spells.profiles) == "table" and spells.profiles[from] then
		spells.profiles[name] = ns.Copy(spells.profiles[from])
	end
	store.profileOrder = store.profileOrder or {}
	for _, known in ipairs(store.profileOrder) do if known == name then return end end
	table.insert(store.profileOrder, name)
end

-- The profile this character should have, and whether it was just written anew.
local function choose(store)
	local db, char, profiles = ns.db, ns.char, store.profiles
	if not db or type(profiles) ~= "table" or not lookIsReady() then return end
	local main = db.main
	local source = main and main.profile or store.activeProfile
	if not profiles[source] then source = store.activeProfile end
	if main then main.profile = source end
	if not main or main.guid == UnitGUID("player") then
		-- The main character stays in its own profile, whoever played last.
		if main and not char.profile then char.profile = source end
		return profiles[char.profile] and char.profile
	end
	if ns.todo == "undo" and char.copiesBefore then
		local old = char.copiesBefore.profile
		char.copiesBefore = nil
		if old and char.profile then
			profiles[char.profile] = old
			return char.profile, true
		end
	end
	if not (char.profile and profiles[char.profile]) then
		if not profiles[source] then return end
		char.profile = freeName(profiles)
		newCopy(store, source, char.profile)
		return char.profile, true
	end
	if ns.todo == "copy" and profiles[source] and char.profile ~= source then
		char.copiesBefore.profile = profiles[char.profile]
		newCopy(store, source, char.profile)
		return char.profile, true
	end
	return char.profile
end

-- EllesmereUI picks a profile for the class here, before anything is built. It is
-- told that this character's class has the character's own profile, for this one call.
local original = EUI.PreSeedSpecProfile
function EUI.PreSeedSpecProfile(...)
	local store = EllesmereUIDB
	local ok, name, fresh = pcall(choose, store or {})
	if not ok then
		geterrorhandler()(name)
		return original(...)
	end
	-- A profile he gave the class in EllesmereUI itself wins.
	if not name or (type(store.specProfiles) == "table" and next(store.specProfiles)) then return original(...) end
	if name == store.activeProfile and not fresh then return original(...) end
	local entry = EUI.CharEntry(true)
	if not entry then return original(...) end
	local specs, last = store.specProfiles, entry.lastSpec
	store.specProfiles = setmetatable({ [0] = name }, { __index = function() return name end })
	entry.lastSpec = last or 1
	local done, problem = pcall(original, ...)
	store.specProfiles, entry.lastSpec = specs, last
	if not done then geterrorhandler()(problem) end
end
