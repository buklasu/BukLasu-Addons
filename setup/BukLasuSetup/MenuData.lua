-- Where the menu's settings live, and what has to happen after a change.
local ADDON, ns = ...

ns.ui = { window = "CharacterFrame" }
local MENU = { metal = "bronze", stone = "grey", accent = "gold", rivets = true, light = 0.3, alpha = 1, scale = 1, metalSize = 1,
	last = true, right = "edges" }

function ns.MenuDB()
	ns.db.menu = ns.db.menu or {}
	for k, v in pairs(MENU) do if ns.db.menu[k] == nil then ns.db.menu[k] = v end end
	return ns.db.menu
end

local function Win() return BukLasuWindowsAPI and BukLasuWindowsAPI.db and BukLasuWindowsAPI end
local function Elles() return BukLasuEllesmereAPI and BukLasuEllesmereAPI.Map and BukLasuEllesmereAPI end
ns.Win, ns.Elles = Win, Elles

local WIN = {
	size = "ApplyAll", tip = "ApplyTips", cmp = "ApplyTips", tipArt = "ApplyTips", font = "ApplyFonts", face = "ApplyFonts", line = "ApplyFonts",
	quest = "ApplyFonts", edge = "RefreshHandles", edgeColor = "RefreshHandles", edgeAlpha = "RefreshHandles", edgeWidth = "RefreshHandles",
	grab = "RefreshHandles", lock = "RefreshHandles", debug = "StartLog",
}

local function Size(name)
	for _, w in ipairs(ns.WINDOW_LIST) do if w[1] == name then return w[3], w[4] end end
	return 400, 450
end
ns.WindowSize = Size

local function simple(find, after)
	return { get = function(k) local db = find() return db and db[k] end,
		set = function(k, v) local db = find() if db then db[k] = v after(k) end end }
end
local function part(name)
	return simple(function() local e = Elles() return e and e[name].DB() end, function(k)
		local m = Elles()[name]
		if name == "Map" and (k:find("^tab") or k == "free") and m.LayoutTabs and m.Ready() then m.LayoutTabs() else m.Refresh() end
	end)
end

ns.SOURCES = {
	win = simple(function() return Win() and Win().db end, function(k) local f = WIN[k] if f then Win()[f]() end end),
	tip = simple(function() return Win() and Win().db.look end, function() Win().ApplyTips() end),
	link = { get = function(k)
			local db = Win() and Win().db
			local s = db and db.windows.ItemRefTooltip
			return s and s[k] or db and k == "scale" and db.tip or 1
		end,
		set = function(k, v) Win().SetWindow("ItemRefTooltip", k, v) Win().ApplyTips() end },
	one = { get = function(k)
			local w, name = Win(), ns.ui.window
			if not w then return end
			if k == "x" or k == "y" then
				local x, y = w.WhereIs(name, Size(name))
				return math.floor((k == "x" and x or y) + 0.5)
			end
			local s = w.db.windows[name]
			return s and s[k] or 1
		end,
		set = function(k, v)
			local w, name = Win(), ns.ui.window
			if k == "x" or k == "y" then
				local x, y = w.WhereIs(name, Size(name))
				if k == "x" then x = v else y = v end
				if not w.PutAt(name, x, y, Size(name)) then ns.Say("open this window first, then move it") end
			else
				w.SetWindow(name, k, v)
			end
		end },
	-- key: the thing and what of it, such as "buffs.hide"
	spot = { get = function(k) local w = Win() if w then return w.GetSpot(k:match("^(%a+)%.(%a+)$")) end end,
		set = function(k, v) local id, what = k:match("^(%a+)%.(%a+)$") Win().SetSpot(id, what, v) end },
	menu = simple(function() return ns.db and ns.MenuDB() end, function() ns.DressMenu() end),
	icon = { get = function(k) if k == "show" then return not ns.db.icon.hide end return ns.db.icon.lock and true or false end,
		set = function(k, v)
			local lib = LibStub("LibDBIcon-1.0")
			if k == "show" then
				ns.db.icon.hide = not v or nil
				if v then lib:Show(ADDON) else lib:Hide(ADDON) end
			elseif v then lib:Lock(ADDON) else lib:Unlock(ADDON) end
		end },
	map = part("Map"), marks = part("Marks"), bars = part("Bars"),
	eumap = { get = function(k) local p = Elles() and Elles().Map.Profile() return p and not p[k] or false end,
		set = function(k, v) local p = Elles() and Elles().Map.Profile() if p then p[k] = not v Elles().Map.Refresh() end end },
	frames = { get = function(k)
			local e = Elles()
			if not e then return end
			if k ~= "all" then return e.Style(k) end
			local one = e.Style("player")
			for _, a in ipairs(e.AREAS) do if e.Style(a) ~= one then return end end
			return one
		end,
		set = function(k, v) Elles().SetStyle(v, k ~= "all" and k or nil) end },
	keep = simple(function() return ns.db end, function() end),
	ui = simple(function() return ns.ui end, function() end),
}

-- Undo goes back to how things were when the menu was opened.
local before, order = {}, {}
function ns.ForgetBefore() before, order = {}, {} end
function ns.HasBefore() return #order > 0 end

function ns.Get(row)
	local v = ns.SOURCES[row.src].get(row.key)
	if v == nil and row.t ~= "gallery" then v = row.def end
	if row.t == "slider" and v then v = v * row.mul end
	return v
end

local function id(row) return row.src .. "." .. row.key .. (row.src == "one" and ns.ui.window or "") end

function ns.Set(row, v)
	if row.t == "slider" then
		v = math.floor(v / row.step + 0.5) * row.step
		v = math.max(row.min, math.min(row.max, v)) / row.mul
	end
	if row.src ~= "ui" and not before[id(row)] then
		before[id(row)] = { src = row.src, key = row.key, v = ns.SOURCES[row.src].get(row.key), window = ns.ui.window }
		order[#order + 1] = id(row)
	end
	ns.SOURCES[row.src].set(row.key, v)
	ns.MenuChanged()
end

function ns.UndoAll()
	local window = ns.ui.window
	for i = #order, 1, -1 do
		local b = before[order[i]]
		ns.ui.window = b.window
		if b.v ~= nil or b.src == "spot" then ns.SOURCES[b.src].set(b.key, b.v) end
	end
	ns.ui.window = window
	ns.ForgetBefore()
	ns.MenuChanged()
end

function ns.ResetPage(page)
	for _, row in ipairs(page.rows) do
		if row.src and row.src ~= "ui" and row.src ~= "one" and row.def ~= nil and ns.HasSource(row.src) then
			if row.t == "slider" then ns.Set(row, row.def * row.mul) else ns.Set(row, row.def) end
		end
	end
	if page.id == "extras" and Win() then
		for _, s in ipairs(Win().SPOTS) do ns.Set({ src = "spot", key = s.id .. ".pos", t = "place" }, nil) end
	end
	if page.id == "each" and Win() then Win().ResetWindow(ns.ui.window) end
	ns.MenuChanged()
end

local NEED = { win = Win, tip = Win, link = Win, one = Win, spot = Win, map = Elles, marks = Elles, bars = Elles, eumap = Elles, frames = Elles, elles = Elles }
function ns.HasSource(src) return not NEED[src] or NEED[src]() and true or false end

-- Style in one click: this menu and the item windows together.
function ns.UsePreset(p)
	for _, src in ipairs({ "menu", "tip" }) do
		if ns.HasSource(src) then
			ns.Set({ src = src, key = "metal", t = "choice" }, p[3])
			ns.Set({ src = src, key = "stone", t = "choice" }, p[4])
		end
	end
	ns.Set({ src = "menu", key = "accent", t = "choice" }, p[5])
end

local LOOKKEYS = { "metal", "stone", "rivets", "light", "alpha", "metalSize" }
local function copyLook(from, to)
	if not (ns.HasSource(from) and ns.HasSource(to)) then return end
	for _, k in ipairs(LOOKKEYS) do
		local v = ns.SOURCES[from].get(k)
		if to == "menu" and k == "alpha" then v = math.max(v, 0.5) end
		ns.Set({ src = to, key = k, t = "choice" }, v)
	end
end

local function first(...)
	for _, f in ipairs({ ... }) do if f then return pcall(f) end end
end
local OPEN = {
	CharacterFrame = function() ToggleCharacter("PaperDollFrame") end,
	PlayerSpellsFrame = function()
		local u = PlayerSpellsUtil
		first(u and u.OpenToSpellBookTab, u and u.TogglePlayerSpellsFrame, ToggleTalentFrame, ToggleSpellBook and function() ToggleSpellBook("spell") end)
	end,
	ProfessionsFrame = function() first(ToggleProfessionsBook) end,
	LFGParentFrame = function() first(LFGVanilla_ToggleFrame and function() LFGVanilla_ToggleFrame(2) end, ToggleLFGParentFrame) end,
	SocialUIFrame = function() first(ToggleFriendsFrame) end,
	MacroFrame = function() first(ShowMacroFrame) end,
}

ns.RUN = {
	menuCenter = function() ns.CenterMenu() end,
	lookToItems = function() copyLook("menu", "tip") end,
	lookToMenu = function() copyLook("tip", "menu") end,
	winReset = function() local w = Win() if w then wipe(w.db.windows) w.ApplyAll() w.ApplyTips() end end,
	oneReset = function() if Win() then Win().ResetWindow(ns.ui.window) end end,
	openWindow = function()
		local f = OPEN[ns.ui.window]
		if InCombatLockdown() then return ns.Say("wait until combat ends") end
		if f then pcall(f) else ns.Say("this one opens only in the game: at a mailbox, a merchant and so on") end
	end,
	moveMode = function() ns.StartMoving() end,
	testWarning = function() if Win() then Win().TestWarning() end end,
	tabsReset = function()
		local m = Elles() and Elles().Map
		if not m then return end
		local db = m.DB()
		db.moved, db.tabX, db.tabY = {}, 0, 0
		if m.Ready() then m.LayoutTabs() end
	end,
	seatsReset = function() if Elles() then Elles().Map.ResetSeats() end end,
	demo = function() if Elles() then Elles().Marks.Demo() end end,
	guideReset = function() if Elles() then Elles().Marks.ResetGuide() end end,
	copyMain = function()
		if not ns.db.main or ns.IsMain() then return ns.Say("this is the main character") end
		ns.Ask("Replace this character's windows, interface and addon list with the main character's?", "Copy", ns.CopyFromMain)
	end,
	undoCopy = function()
		if not ns.CanUndo() then return ns.Say("nothing to undo") end
		ns.Ask("Bring back what this character had before the last copy?", "Undo", ns.Undo)
	end,
	barsRestore = function() ns.BarsRestore() end,
	barsUndo = function() ns.BarsUndo() end,
	makeMain = function() ns.MakeMain() end,
}

-- The map button's right click.
function ns.RightClick()
	local what = ns.MenuDB().right
	if what == "taxi" or what == "shop" or what == "eui" then
		for _, a in ipairs(ns.ADDONS) do
			if a.id == what then local open = a[3]() if open then open() end end
		end
	elseif what == "edges" and Win() then
		ns.SOURCES.win.set("edge", not Win().db.edge)
	elseif what == "reload" then
		ns.Ask("Reload the interface now?", "Reload")
	end
	ns.MenuChanged()
end
