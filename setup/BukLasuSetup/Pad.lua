-- The pad in this addon's own windows: the D-pad goes from button to button, A presses,
-- B and X close. Console Port's cursor does not reliably come to a window of another
-- addon, so it is asked to stay out while one of these is open.
local _, ns = ...

local KEYS = {
	PADDUP = "BukLasuSetupPadBack", PADDLEFT = "BukLasuSetupPadBack",
	PADDDOWN = "BukLasuSetupPadNext", PADDRIGHT = "BukLasuSetupPadNext",
}
local open = {}      -- the newest last
local PAGES = { PADLSHOULDER = "BukLasuSetupPadPrev", PADRSHOULDER = "BukLasuSetupPadPage" } -- windows with pages
local owner = CreateFrame("Frame", "BukLasuSetupPad", UIParent)
local ring

local function usable(b) return b:IsVisible() and b:IsEnabled() end

local function top()
	for i = #open, 1, -1 do if open[i]:IsShown() then return open[i] end end
end

local function choices(f)
	local out = {}
	for _, b in ipairs(f.padButtons()) do if usable(b) then out[#out + 1] = b end end
	return out
end

local function obstruct(on)
	if ConsolePort and ConsolePort.SetCursorObstructor then pcall(ConsolePort.SetCursorObstructor, ConsolePort, owner, on) end
end

local function mark(b)
	if not ring then
		ring = CreateFrame("Frame", nil, UIParent, "BackdropTemplate")
		ring:SetBackdrop({ edgeFile = "Interface\\Tooltips\\UI-Tooltip-Border", edgeSize = 14 })
		ring:SetBackdropBorderColor(1, 0.86, 0.25, 1)
	end
	ring:SetParent(b)
	ring:ClearAllPoints()
	ring:SetPoint("TOPLEFT", -5, 5)
	ring:SetPoint("BOTTOMRIGHT", 5, -5)
	ring:SetFrameLevel(b:GetFrameLevel() + 5)
	ring:Show()
end

local function bind()
	if InCombatLockdown() then return end
	ClearOverrideBindings(owner)
	local f = top()
	obstruct(f ~= nil)
	if ring then ring:Hide() end
	if not f then return end
	local list = choices(f)
	local now
	for _, b in ipairs(list) do if b == f.padAt then now = b end end
	now = now or list[1]
	f.padAt = now
	if now and f.padSeen then f.padSeen(now) end
	if f.padPage then for key, name in pairs(PAGES) do SetOverrideBindingClick(owner, true, key, name) end end
	for key, name in pairs(KEYS) do SetOverrideBindingClick(owner, true, key, name) end
	if now then SetOverrideBindingClick(owner, true, "PAD1", now:GetName()) end
	for _, key in ipairs({ "PAD2", "PAD3" }) do SetOverrideBindingClick(owner, true, key, f.CloseButton:GetName()) end
	if now and (ns.deck or (C_GamePad and C_GamePad.IsEnabled and C_GamePad.IsEnabled())) then mark(now) end
end

local function step(by)
	local f = top()
	if not f then return end
	local list = choices(f)
	if #list == 0 then return end
	local at = 1
	for i, b in ipairs(list) do if b == f.padAt then at = i end end
	f.padAt = list[(at - 1 + by) % #list + 1]
	bind()
end

for name, by in pairs({ BukLasuSetupPadBack = -1, BukLasuSetupPadNext = 1 }) do
	local b = CreateFrame("Button", name, owner)
	b:RegisterForClicks("AnyDown")
	b:SetScript("OnClick", function() step(by) end)
end

for name, by in pairs({ BukLasuSetupPadPrev = -1, BukLasuSetupPadPage = 1 }) do
	local b = CreateFrame("Button", name, owner)
	b:RegisterForClicks("AnyDown")
	b:SetScript("OnClick", function()
		local f = top()
		if f and f.padPage then f.padPage(by) end
	end)
end

-- buttons(): the window's buttons in the order the D-pad takes them.
function ns.UsePad(f, buttons)
	f.padButtons = buttons
	f.PadAgain = function() C_Timer.After(0, bind) end
	f:HookScript("OnShow", function()
		for i = #open, 1, -1 do if open[i] == f then table.remove(open, i) end end
		open[#open + 1] = f
		f.padAt = nil
		C_Timer.After(0, bind)
	end)
	f:HookScript("OnHide", function() C_Timer.After(0, bind) end)
	if ConsolePort and ConsolePort.RemoveInterfaceCursorFrame then pcall(ConsolePort.RemoveInterfaceCursorFrame, ConsolePort, f:GetName()) end
end

owner:RegisterEvent("PLAYER_REGEN_DISABLED")
owner:RegisterEvent("PLAYER_REGEN_ENABLED")
owner:SetScript("OnEvent", function(_, event)
	if event == "PLAYER_REGEN_DISABLED" then
		ClearOverrideBindings(owner)
		obstruct(false)
	else
		bind()
	end
end)
