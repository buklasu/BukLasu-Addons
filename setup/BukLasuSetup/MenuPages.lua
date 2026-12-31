-- What the BukLasu menu holds. Only data: Menu.lua draws it, MenuData.lua reads and writes it.
-- src: whose setting it is. key: its name there. def: what "Reset page" brings back.
local _, ns = ...

local WINDOW_LIST = {
	{ "CharacterFrame", "Character (C)", 540, 424 },
	{ "PlayerSpellsFrame", "Talents and spells (N)", 806, 560 },
	{ "ProfessionsFrame", "Professions (K)", 670, 525 },
	{ "LFGParentFrame", "Looking for Group", 470, 520 },
	{ "SocialUIFrame", "Friends and guild (O)", 420, 480 },
	{ "MerchantFrame", "Merchant", 336, 444 },
	{ "MailFrame", "Mail", 338, 424 },
	{ "TradeFrame", "Trade", 336, 424 },
	{ "QuestFrame", "Quest giver", 338, 496 },
	{ "GossipFrame", "Conversation", 338, 496 },
	{ "ClassTrainerFrame", "Trainer", 338, 424 },
	{ "AuctionHouseFrame", "Auction House", 800, 538 },
	{ "LegacySystemFrame", "Legacy", 700, 520 },
	{ "MacroFrame", "Macros", 338, 424 },
	{ "AddonList", "AddOn list", 500, 478 },
}
ns.WINDOW_LIST = WINDOW_LIST

local windows = {}
for i, w in ipairs(WINDOW_LIST) do windows[i] = { w[1], w[2] } end

local METALS = { { "bronze", "Bronze" }, { "gold", "Old gold" }, { "copper", "Copper" }, { "silver", "Silver" },
	{ "steel", "Dark steel" }, { "emerald", "Emerald" }, { "frost", "Frost" }, { "blood", "Blood" }, { "arcane", "Arcane" } }
local STONES = { { "grey", "Grey" }, { "brown", "Brown" }, { "blue", "Night blue" }, { "green", "Moss" }, { "red", "Dark red" },
	{ "purple", "Purple" }, { "black", "Black" } }
local ACCENTS = { { "gold", "Gold" }, { "bronze", "Bronze" }, { "ice", "Ice" }, { "green", "Green" }, { "red", "Red" },
	{ "pink", "Pink" }, { "white", "White" } }
local MAP_SHAPES = { { 1, "Goblin machine" }, { 2, "Wings" }, { 3, "Tavern sign" }, { 4, "Dwarven" }, { 5, "Shield" }, { 6, "Ribbon" },
	{ 7, "Classic" }, { 8, "Stone" }, { 9, "Orcish" } }
local MAP_PATTERNS = { { 1, "Ice crystal" }, { 2, "Cracks" }, { 3, "Streaks" }, { 4, "Arrows" }, { 5, "Runes" }, { 6, "Scales" }, { 7, "Smooth" },
	{ 8, "Mist" }, { 9, "Waves" }, { 10, "Brushed metal" }, { 11, "Marble" }, { 12, "Cut stone" }, { 13, "Stars" }, { 14, "Aurora" },
	{ 15, "Rope" }, { 16, "Bubbles" } }
local MAP_COLORS = { { 1, "Ice" }, { 2, "Magma" }, { 3, "Arcane" }, { 4, "Gold" }, { 5, "Emerald" }, { 6, "Silver" }, { 7, "Sapphire" },
	{ 8, "Ruby" }, { 9, "Turquoise" }, { 10, "Copper" }, { 11, "Pink" }, { 12, "Night" } }
ns.MAPCOLOR = { { { 6, 34, 124 }, { 16, 112, 224 }, { 96, 208, 255 }, { 190, 240, 255 } }, { { 84, 10, 6 }, { 186, 42, 10 }, { 248, 116, 28 }, { 255, 196, 84 } },
	{ { 58, 16, 150 }, { 138, 38, 214 }, { 236, 104, 232 }, { 255, 206, 255 } }, { { 104, 52, 8 }, { 202, 126, 26 }, { 255, 210, 96 }, { 255, 246, 200 } },
	{ { 4, 60, 42 }, { 14, 146, 86 }, { 124, 230, 116 }, { 222, 255, 196 } }, { { 46, 54, 68 }, { 124, 138, 158 }, { 214, 226, 238 }, { 255, 255, 255 } },
	{ { 10, 14, 96 }, { 34, 54, 200 }, { 92, 132, 255 }, { 200, 214, 255 } }, { { 76, 4, 20 }, { 176, 16, 44 }, { 250, 84, 100 }, { 255, 190, 190 } },
	{ { 4, 62, 74 }, { 10, 146, 156 }, { 110, 238, 226 }, { 214, 255, 250 } }, { { 70, 30, 14 }, { 164, 82, 38 }, { 240, 158, 96 }, { 255, 226, 190 } },
	{ { 92, 14, 70 }, { 200, 46, 136 }, { 255, 146, 200 }, { 255, 222, 240 } }, { { 14, 16, 40 }, { 44, 48, 104 }, { 116, 122, 196 }, { 206, 212, 255 } } }
ns.MAPPLATE = { { 196, 196 }, { 191, 188 }, { 195, 216 }, { 197, 194 }, { 197, 195 }, { 193, 190 }, { 190, 186 }, { 190, 187 }, { 190, 187 } }
local PLATES = { { "zone", "Zone name" }, { "coords", "Coordinates" }, { "clock", "Clock" }, { "gold", "Gold" }, { "rep", "Reputation" },
	{ "armor", "Durability" }, { "bags", "Bag space" }, { "none", "Empty" } }

local FRAMES = { { 0, "Smooth" }, { 1, "Forged bronze" }, { 2, "Riveted" }, { 3, "Gold scrolls" }, { 4, "Stone" }, { 5, "Wood and iron" },
	{ 6, "Spikes" }, { 7, "Magic" }, { 8, "Thorns" } }
local DOTS = { { 1, "Bronze orb" }, { 2, "Gem" }, { 3, "Shield" }, { 4, "Rivet" }, { 5, "Pulsing ring" }, { 6, "Banner" },
	{ 7, "Plain dot" }, { 8, "Diamond" }, { 9, "Star" }, { 10, "Skull" }, { 11, "Cross" }, { 12, "Heart" }, { 13, "Hexagon" }, { 14, "Triangle" } }
local ARROWS = { { 1, "Teardrop" }, { 2, "Arrowhead" }, { 3, "Sword" }, { 4, "Compass needle" }, { 5, "Chevron" },
	{ 6, "Classic" }, { 7, "Slim" }, { 8, "Wing" }, { 9, "Double chevron" }, { 10, "Marker" }, { 11, "Dagger" }, { 12, "Bold" } }
local TINTS = { { 1, "Pink" }, { 2, "Gold" }, { 3, "Ice" }, { 4, "Green" }, { 5, "White" },
	{ 6, "Red" }, { 7, "Orange" }, { 8, "Purple" }, { 9, "Blue" }, { 10, "Turquoise" } }
ns.TINT = { { 1, 0.27, 0.75 }, { 1, 0.75, 0.2 }, { 0.35, 0.8, 1 }, { 0.31, 0.96, 0.47 }, { 1, 1, 1 },
	{ 1, 0.27, 0.24 }, { 1, 0.53, 0.18 }, { 0.71, 0.37, 1 }, { 0.27, 0.47, 1 }, { 0.18, 0.88, 0.8 } }
local PAINTS = { { 0, "Class color" } }
for i, t in ipairs(TINTS) do PAINTS[i + 1] = t end
local GUIDES = { { 1, "Riveted" }, { 2, "Goblin compass" }, { 3, "Runic" }, { 4, "Light" },
	{ 5, "Double chevron" }, { 6, "Dagger" }, { 7, "Slim" }, { 8, "Marker" }, { 9, "Wing" }, { 10, "Bold" } }
local BAR_METALS = { { 1, "Bronze" }, { 2, "Dark bronze" }, { 3, "Old gold" }, { 4, "Blizzard original" } }
ns.BARMETAL = { { 1, 0.67, 0.37 }, { 0.72, 0.46, 0.25 }, { 1, 0.83, 0.42 }, { 0.75, 0.75, 0.75 } }
local EYES = { { 1, "Ice blue" }, { 2, "Fel green" }, { 3, "Red" }, { 4, "Purple" }, { 5, "Gold" }, { 6, "No color" } }

local function toggle(src, key, text, def, tip) return { t = "toggle", src = src, key = key, text = text, def = def, tip = tip } end
-- mul 100: kept as a fraction, shown in percent.
local function slider(src, key, text, min, max, step, def, unit, tip, mul)
	return { t = "slider", src = src, key = key, text = text, min = min, max = max, step = step, def = def, unit = unit or "", tip = tip, mul = mul or 1 }
end
local function percent(src, key, text, min, max, def, tip) return slider(src, key, text, min, max, 5, def, "%", tip, 100) end
local function choice(src, key, text, list, def, tip) return { t = "choice", src = src, key = key, text = text, list = list, def = def, tip = tip } end
local function gallery(src, key, art, list, def, cols, height)
	return { t = "gallery", src = src, key = key, art = art, list = list, def = def, cols = cols, height = height, wide = true }
end
local function button(run, text, label, tip) return { t = "button", run = run, text = text, label = label, tip = tip } end
local function note(text) return { t = "note", text = text, wide = true } end
local function head(text) return { t = "head", text = text, wide = true } end

ns.PRESETS = {
	{ "stone", "Stone and bronze", "bronze", "grey", "gold" }, { "night", "Night watch", "silver", "blue", "ice" },
	{ "royal", "Royal gold", "gold", "purple", "gold" }, { "forge", "Forge", "copper", "red", "bronze" },
	{ "grove", "Grove", "emerald", "green", "green" }, { "iron", "Black iron", "steel", "black", "white" },
}

-- art: the preview on top of the page.
ns.PAGES = {
	{ id = "home", group = "BukLasu", icon = 1, title = "Start", sub = "What you have, and how to switch it on", preview = "home", rows = {
		head("Style in one click"),
		{ t = "presets", wide = true },
		head("The main switches"),
		toggle("win", "bar", "Slider bar under a window", true, "Shift + left click on a window's title bar or edge opens sliders for that window."),
		toggle("win", "tipArt", "Stone item windows", true, "The stone and metal look on every item window."),
		toggle("win", "edge", "Always show window edges", false, "The edge you pull to resize is always visible, not only under the mouse."),
		toggle("map", "on", "BukLasu map", true, "The metal frame, ring and tabs around the map."),
		toggle("marks", "dots", "Party dots on the map", true),
		toggle("marks", "guide", "Arrow to a friend", true),
		toggle("keep", "keepBars", "Bring back vanished spells", true, "When the game wipes your action bars."),
		toggle("spot", "buffs.hide", "Hide the game's buffs", false), toggle("spot", "debuffs.hide", "Hide the game's debuffs", false),
		head("Your addons"),
		{ t = "addons", wide = true },
	} },
	{ id = "look", group = "BukLasu", icon = 2, title = "Menu look", sub = "Colors, metal and size of this menu, and the button at the map", preview = "menu", rows = {
		head("Style"),
		choice("menu", "metal", "Metal", METALS, "bronze"), choice("menu", "stone", "Stone", STONES, "grey"),
		choice("menu", "accent", "Color of titles", ACCENTS, "gold"), toggle("menu", "rivets", "Riveted corners", true),
		percent("menu", "light", "Stone light", 0, 100, 0.3), percent("menu", "alpha", "Opacity", 50, 100, 1),
		head("Size"),
		percent("menu", "scale", "Menu size", 60, 140, 1), percent("menu", "metalSize", "Metal thickness", 50, 160, 1),
		toggle("menu", "last", "Open on the last page", true), button("menuCenter", "Center", "Menu position"),
		head("Button at the map"),
		toggle("icon", "show", "Show the button", true, "Without it the menu opens with /buk"),
		toggle("icon", "lock", "Lock its place", false),
		choice("menu", "right", "Right click opens", { { "none", "Nothing" }, { "taxi", "Taxi Portal" }, { "shop", "Path" }, { "eui", "EllesmereUI" }, { "edges", "Window edges on / off" }, { "reload", "Reload interface" } }, "edges"),
		button("lookToItems", "Copy", "Same style on item windows"),
	} },
	{ id = "windows", group = "Windows", icon = 3, title = "Game windows", sub = "Every window at once: size, edges and how you grab them", need = "win", preview = "window", rows = {
		head("Size"),
		percent("win", "size", "All windows", 50, 200, 1), toggle("win", "lock", "Lock all windows", false, "Nothing can be moved or resized by accident."),
		head("Edges you pull"),
		toggle("win", "edge", "Always visible", false), choice("win", "edgeColor", "Color", ACCENTS, "gold"),
		percent("win", "edgeAlpha", "Brightness", 10, 100, 0.45), slider("win", "edgeWidth", "Line thickness", 1, 5, 1, 1, " px"),
		slider("win", "grab", "Grab width", 4, 24, 1, 8, " px", "Wider is easier to hit on the Steam Deck."),
		slider("win", "snap", "Resize in steps", 0, 25, 5, 0, "%", "0 means smooth."),
		head("Mouse"),
		toggle("win", "double", "Double click resets the size", true), toggle("win", "bar", "Shift + left click: slider bar", true),
		toggle("win", "percent", "Show percent while pulling", true),
		button("winReset", "Reset", "All sizes and places"),
	} },
	{ id = "each", group = "Windows", icon = 4, title = "Each window", sub = "Pick a window, or grab it on the small screen", need = "win", preview = "screen", rows = {
		{ t = "choice", src = "ui", key = "window", text = "Window", list = windows, def = "CharacterFrame" },
		button("openWindow", "Open it", "Show it in the game"),
		percent("one", "scale", "Size", 50, 200, 1), percent("one", "alpha", "Opacity", 30, 100, 1),
		slider("one", "x", "Left - right", 0, 100, 1, 50, "%"), slider("one", "y", "Down - up", 0, 100, 1, 50, "%"),
		button("oneReset", "Reset", "This window only"), button("winReset", "Reset", "All windows"),
		{ t = "note", text = "Sizes and places are remembered separately on the PC and on the Steam Deck.", wide = true },
	} },
	{ id = "items", group = "Windows", icon = 5, title = "Item windows", sub = "Under the mouse, compared, and opened from chat", need = "win", preview = "item", rows = {
		head("Size"),
		percent("win", "tip", "Under the mouse", 40, 150, 0.7), percent("win", "cmp", "Compared items", 50, 150, 1, "Against the one under the mouse."),
		percent("link", "scale", "Opened from chat", 40, 150, 0.7), percent("link", "alpha", "Its opacity", 30, 100, 1),
		head("Look"),
		toggle("win", "tipArt", "Stone and metal", true), choice("tip", "metal", "Metal", METALS, "bronze"),
		choice("tip", "stone", "Stone", STONES, "grey"), toggle("tip", "rivets", "Riveted corners", true),
		percent("tip", "light", "Stone light", 0, 100, 0.3), percent("tip", "alpha", "Opacity", 20, 100, 0.9),
		percent("tip", "metalSize", "Metal thickness", 50, 200, 1), button("lookToMenu", "Copy", "Same style on this menu"),
	} },
	{ id = "text", group = "Windows", icon = 6, title = "Text", sub = "Letters in the game's windows", need = "win", preview = "text", rows = {
		percent("win", "font", "Size", 80, 170, 1), choice("win", "face", "Font", { { "game", "Game style" }, { "clear", "Easy to read" }, { "arial", "Arial Narrow" }, { "morpheus", "Morpheus" }, { "skurri", "Skurri" } }, "game"),
		choice("win", "line", "Outline", { { "none", "None" }, { "thin", "Thin" }, { "thick", "Thick" } }, "none"),
		percent("win", "quest", "Quests and mail", 80, 200, 1, "On top of the size above."),
		note("Text in the action bars, unit frames and chat belongs to EllesmereUI and stays as it is there."),
	} },
	{ id = "extras", group = "Windows", icon = 7, title = "Warnings and buffs", sub = "Texts and icons the game puts on the screen: place, size, or hidden", need = "win", preview = "spots", rows = {
		button("moveMode", "Move", "Move them on the screen", "The menu steps aside. Drag anything, mouse wheel changes its size."),
		button("testWarning", "Show one", "Try a red warning"),
		head("Hide the game's own"),
		toggle("spot", "buffs.hide", "Buffs", false, "The game's own icons. EllesmereUI shows them already."),
		toggle("spot", "debuffs.hide", "Debuffs", false, "The game's own icons, apart from the buffs."),
		toggle("spot", "warn.hide", "Red warnings", false), toggle("spot", "zone.hide", "Zone name", false),
		toggle("spot", "raid.hide", "Raid warnings", false), toggle("spot", "boss.hide", "Boss messages", false),
		head("Size"),
		percent("spot", "buffs.scale", "Buffs", 40, 250, 1), percent("spot", "debuffs.scale", "Debuffs", 40, 250, 1),
		percent("spot", "warn.scale", "Red warnings", 40, 250, 1), percent("spot", "zone.scale", "Zone name", 40, 250, 1),
		percent("spot", "raid.scale", "Raid warnings", 40, 250, 1), percent("spot", "boss.scale", "Boss messages", 40, 250, 1),
		head("Finding conflicts"),
		toggle("win", "debug", "Write down what moves windows", false, "For Claude, when a window jumps. Saved with /reload."),
	} },
	{ id = "frames", group = "Look", icon = 8, title = "Unit frames", sub = "The frame around you, your target, party and raid", need = "elles", preview = "frames", rows = {
		head("One design for all"),
		gallery("frames", "all", "frame", FRAMES, 2, 5, 88),
		head("Or each on its own"),
		choice("frames", "player", "You", FRAMES, 2), choice("frames", "target", "Target", FRAMES, 2),
		choice("frames", "party", "Party", FRAMES, 2), choice("frames", "raid", "Raid", FRAMES, 2),
	} },
	{ id = "map", group = "Look", icon = 9, title = "Map", sub = "Frame, ring, tabs and round buttons", need = "elles", preview = "map", rows = {
		toggle("map", "on", "BukLasu map", true), toggle("map", "animate", "Gentle animation", true),
		head("Shape"),
		gallery("map", "frame", "shape", MAP_SHAPES, 1, 5, 104),
		head("Ring"),
		gallery("map", "color", "color", MAP_COLORS, 1, 6, 44),
		gallery("map", "pattern", "pattern", MAP_PATTERNS, 2, 6, 44),
		choice("map", "power", "Pattern strength", { { 1, "Light" }, { 2, "Medium" }, { 3, "Strong" } }, 3),
		choice("map", "ring60", "Ring at level 60", { { "none", "None, bigger map" }, { "rep", "Reputation" }, { "gear", "Durability and bags" } }, "none"),
		head("Size and place"),
		slider("map", "size", "Map with tabs", 50, 160, 5, 100, "%"), slider("map", "tabSize", "Tabs only", 50, 160, 5, 100, "%"),
		slider("map", "tabX", "Tabs left - right", -200, 200, 1, 0), slider("map", "tabY", "Tabs down - up", -200, 200, 1, 0),
		toggle("map", "free", "Drag tabs one by one", false), button("tabsReset", "Reset", "Place of the tabs"),
		head("Tabs"),
		toggle("map", "clock", "Clock", true), toggle("map", "armor", "Durability", true),
		toggle("map", "bags", "Bag space", true), toggle("map", "gold", "Gold", true),
		toggle("map", "exp", "Experience (gone at 60)", true), toggle("map", "rep", "Reputation", false),
		toggle("map", "zone", "Zone name", false), toggle("map", "clock24", "24-hour clock", true),
		head("Plates at level 60"),
		choice("map", "top60", "Upper", PLATES, "zone"), choice("map", "bottom60", "Lower", PLATES, "coords"),
		head("Round buttons"),
		toggle("eumap", "hideTrackingButton", "Tracking (binoculars)", false), toggle("eumap", "hideGameTime", "Calendar", false),
		note("Shift + left mouse button carries a round button to another socket."), button("seatsReset", "Reset", "Places of the buttons"),
	} },
	{ id = "marks", group = "Look", icon = 10, title = "Party on the map", sub = "Dots, your arrow and the arrow to a friend", need = "elles", preview = "marks", rows = {
		head("Party dots"),
		toggle("marks", "dots", "Party dots", true), choice("marks", "paint", "Color", PAINTS, 0),
		slider("marks", "size", "Small map", 20, 300, 5, 90, "%"), slider("marks", "world", "Big map", 20, 300, 5, 90, "%"),
		gallery("marks", "dot", "dot", DOTS, 1, 7, 64),
		head("Your arrow"),
		toggle("marks", "arrow", "Own arrow", true), choice("marks", "tint", "Color", TINTS, 3),
		slider("marks", "arrowSize", "Small map", 20, 300, 5, 90, "%"), slider("marks", "arrowWorld", "Big map", 20, 300, 5, 90, "%"),
		gallery("marks", "shape", "arrow", ARROWS, 5, 6, 64),
		head("Arrow to a friend"),
		toggle("marks", "guide", "Show it", true), button("guideReset", "Reset", "Place: under the action bar"),
		toggle("marks", "row", "The whole party in a row", true, "Off: one arrow, to the farthest. Never shown in raids."),
		slider("marks", "guideGap", "Space between", 0, 120, 4, 12),
		slider("marks", "guideSize", "Size", 20, 300, 5, 80, "%"), slider("marks", "guideAlpha", "Opacity", 20, 100, 5, 100, "%"),
		toggle("marks", "meters", "Meters", true), toggle("marks", "guideName", "Name", true),
		gallery("marks", "style", "guide", GUIDES, 1, 5, 74),
		head("Names and distance"),
		toggle("marks", "names", "Names on the small map", true), slider("marks", "nameSize", "Size of names", 50, 250, 5, 100, "%"),
		toggle("marks", "edge", "Far friends stay on the rim", true), button("demo", "Show / hide", "Three made-up friends"),
	} },
	{ id = "bars", group = "Look", icon = 11, title = "Action bars", sub = "Metal of the borders and the gryphons", need = "elles", preview = "bars", rows = {
		head("Colors"),
		choice("bars", "border", "Borders", BAR_METALS, 1), choice("bars", "caps", "Gryphons", BAR_METALS, 1),
		choice("bars", "eyes", "Gryphon eyes", EYES, 3),
		head("Lock"),
		toggle("bars", "tail", "The right tail locks the bars", true), toggle("bars", "wag", "An open tail wags", true),
	} },
	{ id = "chars", group = "More", icon = 12, title = "Characters", sub = "What a new character starts with", preview = "chars", rows = {
		button("copyMain", "Copy", "Take everything from the main one"), button("undoCopy", "Undo", "Last copy"),
		button("makeMain", "Set", "Make this one the main"),
		note("Only a new character is asked, once. Copying never touches skills, action bars, key bindings and macros."),
		head("Spells on the action bars"),
		toggle("keep", "keepBars", "Bring them back when they vanish", true, "Remembered for each character and spec. Your own changes stay."),
		button("barsRestore", "Restore", "Put them back now"),
		button("barsUndo", "Undo", "Last repair of the bars"),
		{ t = "note", live = "BarsInfo", text = "", wide = true },
	} },
}
