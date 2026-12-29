-- The button at the map and the window behind it: every setting in one place.
local ADDON, ns = ...

local ICON = "Interface\\AddOns\\" .. ADDON .. "\\media\\icon"
local WIDTH, PAD = 460, 22

local function slash(...)
	for _, key in ipairs({ ... }) do
		if SlashCmdList[key] then return function() SlashCmdList[key]("") end end
	end
end

local function taxiPortal()
	local ace = LibStub("AceAddon-3.0", true)
	local shop = ace and ace:GetAddon("PortalShopV2", true)
	local options = shop and shop:GetModule("Options", true)
	return options and options.Toggle and function() options:Toggle() end
end

local ADDONS = {
	{ "Taxi Portal", "Shop, prices, conversations", taxiPortal },
	{ "BukLasu Windows", "Window sizes, item windows, fonts", function() return slash("BUKLASUWINDOWS") end },
	{ "BukLasu Ellesmere", "Frame designs", function() return slash("BUKLASUELLESMERE") end },
	{ "EllesmereUI", "Bars, frames, map, chat and the rest", function() return slash("EUIOPTIONS") end },
	{ "Console Port", "Gamepad controls", function() return slash("CONSOLEPORT") end },
}

local function label(parent, font, text, x, y, color)
	local f = parent:CreateFontString(nil, "OVERLAY", font)
	f:SetPoint("TOPLEFT", x, y)
	f:SetJustifyH("LEFT")
	f:SetText(text)
	if color then f:SetTextColor(color[1], color[2], color[3]) end
	return f
end

local made = 0   -- the pad presses buttons by name
local function button(parent, text, width, click)
	made = made + 1
	local b = CreateFrame("Button", "BukLasuSetupButton" .. made, parent, "UIPanelButtonTemplate")
	b:SetSize(width, 26)
	b:SetText(text)
	b:SetScript("OnClick", click)
	return b
end

local function window(name, width, height, strata)
	local f = CreateFrame("Frame", name, UIParent)
	f:SetSize(width, height)
	f:SetPoint("CENTER")
	f:SetFrameStrata(strata)
	f:EnableMouse(true)
	f:SetMovable(true)
	f:SetClampedToScreen(true)
	f:RegisterForDrag("LeftButton")
	f:SetScript("OnDragStart", f.StartMoving)
	f:SetScript("OnDragStop", f.StopMovingOrSizing)
	f:Hide()
	ns.Dress(f, 0.5)
	return f
end

-- The yes button is a secure one that types /reload: a plain button's reload does
-- nothing when the pad's cursor presses it. before: what to do first.
local ask
function ns.Ask(text, yes, before)
	if not ask then
		ask = window("BukLasuSetupAsk", 430, 150, "FULLSCREEN_DIALOG")
		ask.text = ask:CreateFontString(nil, "OVERLAY", "GameFontHighlightLarge")
		ask.text:SetPoint("TOP", 0, -30)
		ask.text:SetWidth(370)
		ask.yes = CreateFrame("Button", "BukLasuSetupAskYes", ask, "SecureActionButtonTemplate, UIPanelButtonTemplate")
		ask.yes:SetSize(160, 26)
		ask.yes:SetAttribute("type", "macro")
		ask.yes:SetAttribute("macrotext", "/reload")
		ask.yes:SetAttribute("useOnKeyDown", false)
		ask.yes:RegisterForClicks("AnyUp")
		ask.yes:SetScript("PreClick", function()
			local first = ask.before
			ask.before = nil
			if first and not InCombatLockdown() then first() end
		end)
		ask.yes:SetPoint("BOTTOMRIGHT", ask, "BOTTOM", -6, 24)
		ask.CloseButton = button(ask, "Later", 160, function() if not InCombatLockdown() then ask:Hide() end end)
		ask.CloseButton:SetPoint("BOTTOMLEFT", ask, "BOTTOM", 6, 24)
		ns.UsePad(ask, function() return { ask.yes, ask.CloseButton } end)
		-- A window with a secure button cannot be touched in combat: it steps aside.
		ask:RegisterEvent("PLAYER_REGEN_DISABLED")
		ask:RegisterEvent("PLAYER_REGEN_ENABLED")
		ask:SetScript("OnEvent", function(self, event)
			if event == "PLAYER_REGEN_DISABLED" then
				self.back = self:IsShown()
				self:Hide()
			elseif self.back then
				self.back = nil
				self:Show()
			end
		end)
	end
	if InCombatLockdown() then return ns.Say("wait until combat ends") end
	ask.before = before
	ask.text:SetText(text)
	ask.yes:SetText(yes)
	ask:ClearAllPoints()
	ask:SetPoint("CENTER")
	ask:Show()
end

local panel
local function refresh()
	local main = ns.db.main
	local isMain = ns.IsMain()
	local name = main and main.name or "nobody yet"
	panel.who:SetText(isMain and "New characters start like this one."
		or "This character has its own copy. Changes here stay here.")
	panel.main:SetText("Main character: " .. name .. (ns.deck and "  (Steam Deck)" or "  (PC)"))
	panel.copy:SetText("Copy from " .. name)
	panel.copy:SetEnabled(main ~= nil and not isMain)
	panel.undo:SetEnabled(ns.CanUndo() and not isMain)
	panel.make:SetEnabled(not isMain)

	local y = -222
	for _, row in ipairs(panel.rows) do
		row.open = row.find()
		row:SetShown(row.open and true or false)
		if row.open then
			row:SetPoint("TOPLEFT", PAD, y)
			y = y - 56
		end
	end
	panel:SetHeight(-y + 24)
end

local function create()
	panel = window("BukLasuSetupPanel", WIDTH, 500, "HIGH")
	tinsert(UISpecialFrames, "BukLasuSetupPanel")   -- closes with Escape
	panel.CloseButton = CreateFrame("Button", "BukLasuSetupPanelCloseButton", panel, "UIPanelCloseButton")
	panel.CloseButton:SetPoint("TOPRIGHT", -10, -10)
	local icon = panel:CreateTexture(nil, "ARTWORK")
	icon:SetTexture(ICON)
	icon:SetSize(36, 36)
	local title = panel:CreateFontString(nil, "OVERLAY", "GameFontNormalHuge")
	title:SetPoint("TOP", 20, -26)
	title:SetText("BukLasu")
	title:SetTextColor(ns.GOLD[1], ns.GOLD[2], ns.GOLD[3])
	icon:SetPoint("RIGHT", title, "LEFT", -10, 0)

	label(panel, "GameFontNormalLarge", "Character", PAD + 8, -74, ns.GOLD)
	panel.who = label(panel, "GameFontHighlight", "", PAD + 8, -98)
	panel.main = label(panel, "GameFontDisable", "", PAD + 8, -118)
	panel.copy = button(panel, "", 206, function()
		ns.Ask("Replace this character's windows, interface and addon list with the main character's?", "Copy", ns.CopyFromMain)
	end)
	panel.copy:SetPoint("TOPLEFT", PAD + 6, -140)
	panel.undo = button(panel, "Undo last copy", 190, function()
		ns.Ask("Bring back what this character had before the last copy?", "Undo", ns.Undo)
	end)
	panel.undo:SetPoint("LEFT", panel.copy, "RIGHT", 8, 0)
	panel.make = button(panel, "Make this the main character", 404, function()
		ns.MakeMain()
		refresh()
	end)
	panel.make:SetPoint("TOPLEFT", panel.copy, "BOTTOMLEFT", 0, -6)

	panel.rows = {}
	for i, a in ipairs(ADDONS) do
		local row = CreateFrame("Frame", nil, panel)
		row:SetSize(WIDTH - 2 * PAD, 52)
		local back = row:CreateTexture(nil, "BACKGROUND")
		back:SetAllPoints()
		back:SetColorTexture(0, 0, 0, 0.35)
		label(row, "GameFontNormalLarge", a[1], 10, -8, ns.GOLD)
		label(row, "GameFontHighlightSmall", a[2], 10, -31)
		row.find = a[3]
		row.button = button(row, "Open settings", 130, function()
			panel:Hide()
			row.open()
		end)
		row.button:SetPoint("RIGHT", -8, 0)
		panel.rows[i] = row
	end
	panel:SetScript("OnShow", refresh)
	ns.UsePad(panel, function()
		local list = { panel.copy, panel.undo, panel.make }
		for _, row in ipairs(panel.rows) do list[#list + 1] = row.button end
		return list
	end)
end

function ns.TogglePanel()
	if not ns.db then return end
	if not panel then create() end
	panel:SetShown(not panel:IsShown())
end

function ns.CreateIcon()
	local feed = LibStub("LibDataBroker-1.1"):NewDataObject(ADDON, {
		type = "launcher",
		label = "BukLasu",
		icon = ICON,
		OnClick = ns.TogglePanel,
		OnTooltipShow = function(tip)
			tip:SetText("BukLasu", 1, 0.82, 0.12)
			tip:AddLine("All settings of your addons", 0.95, 0.95, 0.95)
		end,
	})
	if feed then LibStub("LibDBIcon-1.0"):Register(ADDON, feed, ns.db.icon) end
end

SLASH_BUKLASUSETUP1 = "/bsetup"
SlashCmdList.BUKLASUSETUP = ns.TogglePanel
