-- The game's own Edit Mode layout. Every character gets one of its own (a Character
-- layout), so moving things on one of them moves nothing on the others. The game can
-- bring layouts from another computer, so the PC and the Steam Deck use their own names.
local _, ns = ...

local NAMES = { pc = "BukLasu PC", deck = "BukLasu Steam Deck" }
local MOST = 5   -- the game's limit for each kind

local function own() return ns.deck and NAMES.deck or NAMES.pc end
local function other() return ns.deck and NAMES.pc or NAMES.deck end

local function read()
	local EUI = EllesmereUI
	if not (EUI and EUI.EditModeLayoutsForSave and C_EditMode and EditModeManagerFrame and EditModeManagerFrame.accountSettings) then return end
	local info, presets = EUI.EditModeLayoutsForSave()
	if info then return info, presets, info.layouts[info.activeLayout] end
end

function ns.LayoutName()
	local _, _, active = read()
	return active and active.layoutName
end

function ns.LayoutText()
	local _, _, active = read()
	local ok, text = pcall(C_EditMode.ConvertLayoutInfoToString, active)
	return ok and type(text) == "string" and text or nil
end

local function select(name)
	local info = read()
	for i, l in ipairs(info and info.layouts or {}) do
		if l.layoutName == name then
			pcall(C_EditMode.SetActiveLayout, i)
			return true
		end
	end
end

function ns.RememberLayout(main)
	local info, presets, active = read()
	if not active or info.activeLayout <= presets or active.layoutName == other() then return end
	main.layout = ns.LayoutText() or main.layout
end

-- Puts a layout in as this character's own and turns it on. The caller reloads.
local function put(layout)
	local info, presets = read()
	if not info or not layout then return false end
	local mgr, kind = EditModeManagerFrame, Enum.EditModeLayoutType.Character
	layout.layoutType, layout.layoutName = kind, own()
	local styles = Enum.InputDeviceInterfaceType
	if styles and styles.Gamepad and layout.interfaceStyle == styles.Gamepad then
		if mgr.ReconcileWithGamepad then mgr:ReconcileWithGamepad(layout) end
	elseif mgr.ReconcileWithModern then
		mgr:ReconcileWithModern(layout)
	end
	local slot, count = nil, 0
	for i = presets + 1, #info.layouts do
		local l = info.layouts[i]
		if l.layoutType == kind then
			count = count + 1
			if l.layoutName == own() then slot = i end
		end
	end
	if not slot then
		if count >= MOST then
			ns.Say("no room for this character's window layout: delete one of its layouts in Edit Mode")
			return false
		end
		slot = #info.layouts + 1
	end
	info.layouts[slot], info.activeLayout = layout, slot
	C_EditMode.SaveLayouts(info)
	C_EditMode.SetActiveLayout(slot)
	ns.char.ownLayout = true
	return true
end

function ns.ApplyLayout(text)
	if type(text) ~= "string" then return false end
	local ok, layout = pcall(C_EditMode.ConvertStringToLayoutInfo, text)
	if not ok or not layout then return false end
	local fine, done = pcall(put, layout)
	return fine and done or false
end

-- A copy writes over the character's own layout, so that one comes back as it was.
function ns.RestoreLayout(name, text)
	if name == own() then return ns.ApplyLayout(text) end
	return name and select(name)
end

-- A character that shares its layout with others gets a copy of what it has now, and
-- one that comes back from the other computer gets this computer's layout again.
function ns.OwnLayout()
	local info, presets, active = read()
	if not active then return false end
	if ns.char.ownLayout then
		return active.layoutName == other() and select(own()) or false
	end
	if active.layoutName == other() then return ns.ApplyLayout(ns.db.main and ns.db.main.layout) end
	if info.activeLayout <= presets or active.layoutType == Enum.EditModeLayoutType.Character then
		ns.char.ownLayout = true   -- a preset or its own already
		return false
	end
	local fine, done = pcall(put, ns.Copy(active))
	return fine and done or false
end
