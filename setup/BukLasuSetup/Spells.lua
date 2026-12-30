-- What lies on the action bars, remembered for each character and each of its two specs.
-- When the game wipes the bars, or mixes them up while changing spec, they come back.
-- Changes made by hand are simply remembered. Nothing is touched in combat.
local _, ns = ...

local SLOTS = 180
local spec          -- the one whose bars we are looking at; nil until the login check
local busy          -- we are placing things ourselves
local guard = 0     -- until then the game may still be shuffling after a spec change
local failed = {}   -- [slot]: could not be placed, so it does not count as missing
local tries, triesFrom = 0, -100

local function Spec()
	local n = C_SpecializationInfo and C_SpecializationInfo.GetActiveSpecGroup and C_SpecializationInfo.GetActiveSpecGroup()
	return n == 2 and 2 or 1
end

local function On() return ns.db.keepBars ~= false end
-- The Loadouts addon does the same job; two at once would argue.
function ns.OtherKeepsBars() return C_AddOns.IsAddOnLoaded and C_AddOns.IsAddOnLoaded("Loadouts") and true or false end

local function Saved(n)
	ns.char.bars = ns.char.bars or {}
	return ns.char.bars[n]
end

local function Read(slot)
	if not HasAction(slot) then return end
	local kind, id, sub = GetActionInfo(slot)
	if not kind or id == nil then return end
	if kind == "macro" then
		-- A macro slot may tell the spell inside it, so macros go by their name.
		local name = GetActionText(slot)
		if (not name or name == "") and (not sub or sub == "" or sub == "macro") then name = GetMacroInfo(id) end
		if not name or name == "" then return end
		return { kind, name }
	end
	return { kind, id }
end

local function ReadAll()
	local all = {}
	for slot = 1, SLOTS do all[slot] = Read(slot) end
	return all
end

local function Same(a, b) return a and b and a[1] == b[1] and a[2] == b[2] or false end

local function Known(e)
	if e[1] ~= "spell" then return true end
	local fn = C_SpellBook and C_SpellBook.IsSpellKnown or IsPlayerSpell
	if not fn then return true end
	local ok, known = pcall(fn, e[2])
	return not ok or known and true or false
end

local function Take(e)
	ClearCursor()
	local kind, id = e[1], e[2]
	if kind == "spell" then C_Spell.PickupSpell(id)
	elseif kind == "macro" then
		local i = GetMacroIndexByName(id)
		if i and i > 0 then PickupMacro(i) end
	elseif kind == "item" then C_Item.PickupItem(id)
	elseif kind == "summonmount" and C_MountJournal then
		local _, spell = C_MountJournal.GetMountInfoByID(id)
		if spell then C_Spell.PickupSpell(spell) end
	elseif kind == "summonpet" and C_PetJournal then C_PetJournal.PickupPet(id)
	elseif kind == "equipmentset" and C_EquipmentSet then
		local set = type(id) == "number" and id or C_EquipmentSet.GetEquipmentSetID(id)
		if set then C_EquipmentSet.PickupEquipmentSet(set) end
	end
	return GetCursorInfo() ~= nil
end

-- How many things are saved, and how many of them are gone although they could be there.
local function Missing(want)
	local all, gone = 0, 0
	for slot, e in pairs(want) do
		all = all + 1
		if not failed[slot] and not HasAction(slot) and Known(e) then gone = gone + 1 end
	end
	return all, gone
end
local function Wiped(want)
	local all, gone = Missing(want)
	return gone >= 4 and gone >= all * 0.3
end

-- whole: the saved layout wins everywhere (a spec change). Otherwise only empty places are filled.
-- exact: also empties what was empty (Undo). Returns how many places changed.
local function Place(want, whole, exact)
	local at, count = {}, 0
	for _, e in pairs(want) do if e[1] == "spell" then at[e[2]] = true end end
	busy = true
	for slot = 1, SLOTS do
		local e, now = want[slot], Read(slot)
		if e and not Same(e, now) and (not now or whole or exact) then
			if Known(e) and pcall(Take, e) and GetCursorInfo() then
				PlaceAction(slot)
				failed[slot] = nil
				count = count + 1
			else
				failed[slot] = true
			end
			ClearCursor()
		elseif not e and now and (exact or whole and now[1] == "spell" and at[now[2]]) then
			-- A second copy of a spell that has its own place: the game drops these in after a spec change.
			PickupAction(slot)
			ClearCursor()
			count = count + 1
		end
	end
	busy = false
	return count
end

local function Save()
	local old, new = Saved(spec), ReadAll()
	-- A spell not known at the moment (its talent is off) keeps its place.
	for slot, e in pairs(old or {}) do
		if not new[slot] and not Known(e) then new[slot] = e end
	end
	ns.char.bars[spec] = new
end

local waiting -- something to do once combat ends or the hand is empty
local Look
local function Later(seconds, why)
	waiting = why
	C_Timer.After(seconds, function()
		if waiting == why then waiting = nil Look(why) end
	end)
end

local function Restore(want, whole, exact)
	ns.char.barsBefore = { spec = spec, bars = ReadAll() }
	local count = Place(want, whole, exact)
	if ns.MenuChanged then ns.MenuChanged() end
	return count
end

-- why: "login", "spec", "slots" (something changed on the bars)
function Look(why)
	if not ns.char or busy then return end
	if InCombatLockdown() then waiting = "combat" return end
	if GetCursorInfo() then return Later(1, why) end -- something is being carried right now
	local now = Spec()
	local changed = spec and spec ~= now
	if changed and why ~= "spec" then return Later(2.5, "spec") end
	if not spec and why ~= "login" then return end
	spec = now
	local want = Saved(spec)
	if not want or next(want) == nil then Save() return end
	if not On() then Save() return end
	if ns.OtherKeepsBars() then
		if not Wiped(want) then Save() end
		return
	end
	if why == "spec" then
		failed = {}
		guard = GetTime() + 5
		local _, gone = Missing(want)
		local count = Restore(want, true)
		if gone >= 4 and count > 0 then ns.Say(("spec %d: %d places on the bars are back"):format(spec, count)) end
		return
	end
	if GetTime() < guard then Place(want, true) return end
	if Wiped(want) then
		if GetTime() - triesFrom > 60 then tries, triesFrom = 0, GetTime() end
		tries = tries + 1
		if tries <= 3 then
			local count = Restore(want)
			ns.Say(("the bars were wiped, %d places are back. Not what you wanted? Undo is in the menu, page Characters"):format(count))
			return Later(1.5, "slots")
		end
	end
	Save()
end

---------------------------------------------------------------
-- For the menu
---------------------------------------------------------------
local function Ready()
	if InCombatLockdown() then ns.Say("wait until combat ends") return end
	return spec ~= nil
end
function ns.BarsRestore()
	if not Ready() then return end
	local want = Saved(spec)
	if not want then return end
	failed = {}
	ns.Say(("%d places on the bars changed"):format(Restore(want, true)))
end
function ns.BarsUndo()
	if not Ready() then return end
	local b = ns.char.barsBefore
	if not b or b.spec ~= spec then return ns.Say("nothing to undo for this spec") end
	ns.char.barsBefore = nil
	Place(b.bars, true, true)
	ns.char.bars[spec] = b.bars
	ns.Say("the bars are as they were before the last repair")
end
function ns.BarsInfo()
	local out = {}
	for i = 1, 2 do
		local n = 0
		for _ in pairs(ns.char and ns.char.bars and ns.char.bars[i] or {}) do n = n + 1 end
		if n > 0 then out[#out + 1] = ("spec %d: %d"):format(i, n) end
	end
	local text = #out > 0 and "Remembered, " .. table.concat(out, ", ") or "Nothing remembered yet"
	return ns.OtherKeepsBars() and text .. ". The Loadouts addon is on, so this one only watches." or text
end

---------------------------------------------------------------
local frame = CreateFrame("Frame")
for _, event in ipairs({ "PLAYER_ENTERING_WORLD", "PLAYER_REGEN_ENABLED", "ACTIONBAR_SLOT_CHANGED", "SPELLS_CHANGED",
	"ACTIVE_TALENT_GROUP_CHANGED", "PLAYER_TALENT_UPDATE", "TRAIT_CONFIG_UPDATED" }) do
	pcall(frame.RegisterEvent, frame, event) -- not every client knows them all
end
frame:SetScript("OnEvent", function(_, event)
	if busy or not ns.char then return end
	if event == "PLAYER_ENTERING_WORLD" then
		if not spec then Later(4, "login") end
	elseif event == "PLAYER_REGEN_ENABLED" then
		if waiting == "combat" then Later(1, spec and "slots" or "login") end
	elseif waiting ~= "login" and waiting ~= "spec" and waiting ~= "combat" then
		if event == "SPELLS_CHANGED" then failed = {} end
		if waiting ~= "slots" then Later(1, "slots") end
	end
end)
