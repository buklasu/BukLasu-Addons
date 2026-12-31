-- The build here and the talent plan in AllClassPlan always go together: what you changed last, there or here, counts.
-- Only through AllClassPlan's own "/acp plan" command, and only for the character you play.
local _, ns = ...

-- Its plans in its own order, and which of them fit our builds (the first one is taken).
local PLANS = {
	DRUID = { "feral", "balance", "resto", builds = { balance = { "balance" }, ["feral-cat"] = { "feral" }, ["feral-bear"] = { "feral" }, restoration = { "resto" } } },
	HUNTER = { "bm", "mm", "sv", builds = { ["beast-mastery"] = { "bm" }, marksmanship = { "mm" }, survival = { "sv" } } },
	MAGE = { "frost", "frostsolo", "frostaoe", "fire", "arcane", builds = { frost = { "frost", "frostsolo", "frostaoe" }, fire = { "fire" }, arcane = { "arcane" } } },
	PALADIN = { "prot", "ret", "holy", builds = { retribution = { "ret" }, protection = { "prot" }, holy = { "holy" } } },
	PRIEST = { "shadow", "holy", "disc", builds = { shadow = { "shadow" }, holy = { "holy" }, discipline = { "disc" } } },
	ROGUE = { "combat", "assa", "sub", builds = { combat = { "combat" }, assassination = { "assa" }, subtlety = { "sub" } } },
	SHAMAN = { "enhancement", "drakeosvr", "elemental", "resto", builds = { enhancement = { "enhancement", "drakeosvr" }, elemental = { "elemental" }, restoration = { "resto" } } },
	WARLOCK = { "affliction", "demonology", "destruction", builds = { affliction = { "affliction" }, demonology = { "demonology" }, destruction = { "destruction" } } },
	WARRIOR = { "arms", "englundz", "fury", "prot", builds = { arms = { "arms", "englundz" }, fury = { "fury" }, protection = { "prot" } } },
}

local function In(list, key)
	for _, k in ipairs(list) do if k == key then return true end end
	return false
end

function ns.SetTalentPlan(char)
	local db, run = AllClassPlanDB, SlashCmdList and SlashCmdList.ALLCLASSPLAN
	local plans = PLANS[char.class]
	local fit = plans and plans.builds[ns.Build(char).id]
	if char ~= ns.Me() or type(db) ~= "table" or not run or not fit then return end
	-- A plan you imported from a link comes before the ones that AllClassPlan brings.
	local mine = type(db.importPlan) == "table" and db.importPlan or nil
	local want = mine and In(fit, mine.like) and "import" or fit[1]
	if db.plan == want or want ~= "import" and In(fit, db.plan) then char.plan = db.plan return end
	-- The command goes to the next plan, so start from the one before.
	local before = plans[#plans]
	if want ~= "import" then
		for i, k in ipairs(plans) do if k == want then before = plans[i - 1] or mine and "import" or plans[#plans] end end
	end
	db.plan = before
	for _ = 1, #plans + 1 do
		if not pcall(run, "plan") or db.plan == want then break end
	end
	char.plan = db.plan -- our own change, not one to follow
end

-- The other way: the plan was changed in AllClassPlan, so the build here follows.
local function Follow()
	local char, db = ns.Me(), AllClassPlanDB
	if not char or type(db) ~= "table" or not PLANS[char.class] then return end
	if db.plan == nil then -- never chosen there: ours counts
		if not InCombatLockdown() and not char.asked then char.asked = true ns.SetTalentPlan(char) end
		return
	end
	if db.plan == char.plan then return end
	char.plan = db.plan
	local key = db.plan == "import" and type(db.importPlan) == "table" and db.importPlan.like or db.plan
	local fits = PLANS[char.class].builds
	if In(fits[ns.Build(char).id] or {}, key) then return end
	for _, b in ipairs(ns.CLASSES[char.class].builds) do
		if In(fits[b.id] or {}, key) then
			char.build, char.style, char.pick = b.id, nil, {}
			ns.Changed()
			ns.RefreshRotation()
			return
		end
	end
end
ns.FollowTalentPlan = Follow

function ns.WatchTalentPlan() C_Timer.NewTicker(1, Follow) end
