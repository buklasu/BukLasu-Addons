-- The button at the map, the list of addons behind it, and the question window.
local ADDON, ns = ...

local ICON = "Interface\\AddOns\\" .. ADDON .. "\\media\\icon"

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

local function shopping()
	return BukLasuShopping and BukLasuShopping.Open and function() BukLasuShopping.Open(BukLasuShopping.GUIDE and "guide" or "shop") end
end

ns.ADDONS = {
	{ "Taxi Portal", "Shop, prices, conversations", taxiPortal, id = "taxi" },
	{ "BukLasu Path", "Talents, rotation, bars, shopping", shopping, id = "shop" },
	{ "BukLasu Windows", "Window sizes, item windows, fonts", function() return slash("BUKLASUWINDOWS") end, id = "win", page = "windows" },
	{ "BukLasu Ellesmere", "Unit frames, map, action bars", function() return slash("BUKLASUELLESMERE") end, id = "elles", page = "frames" },
	{ "EllesmereUI", "Bars, frames, map, chat and the rest", function() return slash("EUIOPTIONS") end, id = "eui" },
	{ "Console Port", "Gamepad controls", function() return slash("CONSOLEPORT") end, id = "pad" },
}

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
-- no, refuse: the other button's text and what it does; "Later" and nothing if left out.
function ns.Ask(text, yes, before, no, refuse)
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
		ask.CloseButton = button(ask, "Later", 160, function()
			if InCombatLockdown() then return end
			ask:Hide()
			if ask.refuse then ask.refuse() end
		end)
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
	ask.before, ask.refuse = before, refuse
	ask.CloseButton:SetText(no or "Later")
	ask.text:SetText(text)
	ask.yes:SetText(yes)
	ask:ClearAllPoints()
	ask:SetPoint("CENTER")
	ask:Show()
end

function ns.CreateIcon()
	local feed = LibStub("LibDataBroker-1.1"):NewDataObject(ADDON, {
		type = "launcher",
		label = "BukLasu",
		icon = ICON,
		OnClick = function(_, button) if button == "RightButton" then ns.RightClick() else ns.TogglePanel() end end,
		OnTooltipShow = function(tip)
			tip:SetText("BukLasu", 1, 0.82, 0.12)
			tip:AddLine("Left click: all settings", 0.95, 0.95, 0.95)
			for _, row in ipairs(ns.PAGES[2].rows) do
				if row.key == "right" and ns.MenuDB().right ~= "none" then
					for _, item in ipairs(row.list) do
						if item[1] == ns.MenuDB().right then tip:AddLine("Right click: " .. item[2], 0.95, 0.95, 0.95) end
					end
				end
			end
		end,
	})
	if feed then LibStub("LibDBIcon-1.0"):Register(ADDON, feed, ns.db.icon) end
end
