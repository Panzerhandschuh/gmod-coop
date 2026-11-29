DIFFICULTY = DIFFICULTY or {}

-- Indexed by level + 1. Respawn delays are in seconds, rising by respawnStep per death up to respawnMax.
DIFFICULTY.Levels = {
	{ name = "Normal", desc = "standard enemies and damage, 5-8s respawn", damage = 1, extraChance = 0, respawn = 5, respawnStep = 1, respawnMax = 8 },
	{ name = "Hard", desc = "25% more damage, 1.5x enemies, 8-17s respawn", damage = 1.25, extraChance = 0.5, respawn = 8, respawnStep = 3, respawnMax = 17 },
	{ name = "Insane", desc = "50% more damage, 2x enemies, 8-17s respawn", damage = 1.5, extraChance = 1, respawn = 8, respawnStep = 3, respawnMax = 17 },
}

-- The randomizer only swaps a class for another in its own tier. Classes not listed are never randomized or duplicated.
DIFFICULTY.Tiers = {
	weak = {
		"npc_headcrab",
		"npc_headcrab_fast",
		"npc_headcrab_black",
		"npc_zombie_torso",
		"npc_fastzombie_torso",
		"monster_snark",
	},
	regular = {
		"npc_zombie",
		"npc_fastzombie",
		"npc_zombine",
		"npc_poisonzombie",
		"npc_antlion",
		"monster_houndeye",
		"monster_bullchicken",
	},
	-- monster_barney is left out because the gamemode blocks player damage to it
	armed = {
		"npc_combine_s",
		"npc_metropolice",
		"npc_citizen",
		"monster_human_grunt",
		"monster_alien_grunt",
		"monster_human_assassin",
	},
	boss = {
		"monster_gargantua",
		"npc_antlionguard",
		"npc_hunter",
	},
}

local TIER_OF = {}
for tier, classes in pairs(DIFFICULTY.Tiers) do
	for _, class in ipairs(classes) do
		TIER_OF[class] = tier
	end
end
TIER_OF["npc_headcrab_poison"] = "weak" -- Engine alias of npc_headcrab_black

-- Keyvalues rolled when the randomizer spawns one of these classes
local NPC_LOADOUTS = {
	npc_combine_s = { additionalequipment = { "weapon_smg1", "weapon_ar2", "weapon_shotgun" } },
	npc_metropolice = { additionalequipment = { "weapon_pistol", "weapon_smg1" } },
	npc_citizen = {
		additionalequipment = { "weapon_pistol", "weapon_smg1", "weapon_ar2", "weapon_shotgun", "weapon_rpg" },
		citizentype = { "3" }, -- Rebel
	},
	-- MP5, MP5 + grenades, MP5 + grenade launcher, shotgun, shotgun + grenades
	monster_human_grunt = { weapons = { "1", "3", "5", "8", "10" } },
}

local HOSTILE_CLASSIFY = {}
for _, name in ipairs({
	"CLASS_ANTLION", "CLASS_BARNACLE", "CLASS_COMBINE", "CLASS_COMBINE_GUNSHIP", "CLASS_COMBINE_HUNTER",
	"CLASS_HEADCRAB", "CLASS_MANHACK", "CLASS_METROPOLICE", "CLASS_MILITARY", "CLASS_SCANNER", "CLASS_STALKER",
	"CLASS_ZOMBIE", "CLASS_PROTOSNIPER", "CLASS_MACHINE", "CLASS_HUMAN_MILITARY", "CLASS_ALIEN_MILITARY",
	"CLASS_ALIEN_MONSTER", "CLASS_ALIEN_PREY", "CLASS_ALIEN_PREDATOR", "CLASS_ALIEN_BIOWEAPON",
}) do
	if (_G[name]) then
		HOSTILE_CLASSIFY[_G[name]] = true
	end
end

local FRIENDLY_CLASSIFY = {}
for _, name in ipairs({
	"CLASS_PLAYER_ALLY", "CLASS_PLAYER_ALLY_VITAL", "CLASS_CITIZEN_PASSIVE", "CLASS_CITIZEN_REBEL", "CLASS_VORTIGAUNT",
	"CLASS_CONSCRIPT", "CLASS_HACKED_ROLLERMINE", "CLASS_HUMAN_PASSIVE",
}) do
	if (_G[name]) then
		FRIENDLY_CLASSIFY[_G[name]] = true
	end
end

local SCRIPT_KEYS = { m_iszentity = true, actor = true }
for i = 1, 8 do
	SCRIPT_KEYS["target" .. i] = true
end

-- Keys that refer to an NPC by name; class names are skipped so whole classes stay alterable
local NAME_KEYS = {
	ai_relationship = { subject = true, target = true },
	filter_activator_name = { filtername = true },
}

-- "target" is the NPC's starting path
local COPY_KEYS = { "target", "sleepstate", "wakeradius", "wakesquad", "hintgroup", "ignoreunseenenemies", "weapons", "citizentype" }

local SF_WAIT_FOR_SCRIPT = 128
local SF_TEMPLATE = 2048
-- Spawnflag bits that mean the same thing on every NPC class, minus wait-for-script and template
local GENERIC_SPAWNFLAGS = 30495

local MAX_HOSTILES = 80
local MAX_RANDOM_HEALTH = 200 -- Non-boss tiers reject classes tougher than this
local REQUEST_RATIO = 0.4 -- Share of active players who must ask for the same setting

-- Lua state resets on map load, so every map starts on Normal and needs a new vote
local level = 0
local randomizer = false

local hostiles = {}
local scriptTargets = {}
local scriptPrefixes = {}
local unavailable = {}

function DIFFICULTY.GetLevel()
	return level
end

function DIFFICULTY.GetLevelInfo()
	return DIFFICULTY.Levels[DIFFICULTY.GetLevel() + 1]
end

function DIFFICULTY.DamageScale()
	return DIFFICULTY.GetLevelInfo().damage
end

function DIFFICULTY.RandomizerOn()
	return randomizer
end

function DIFFICULTY.BlocksDamage(target, dmginfo)
	if (!randomizer || !hostiles[target]) then return false end

	local attacker = dmginfo:GetAttacker()
	return attacker != target && hostiles[attacker] == true
end

local function UpdateGlobals()
	SetGlobalInt("CoopDifficulty", level)
	SetGlobalBool("CoopRandomizer", randomizer)
end

local function Pacify(npc)
	for other in pairs(hostiles) do
		if (IsValid(other) && other != npc) then
			npc:AddEntityRelationship(other, D_LI, 99)
			other:AddEntityRelationship(npc, D_LI, 99)
		end
	end
end

local function CountHostiles()
	local count = 0
	for npc in pairs(hostiles) do
		if (IsValid(npc)) then
			count = count + 1
		else
			hostiles[npc] = nil
		end
	end
	return count
end

function DIFFICULTY.SetLevel(value)
	level = math.Clamp(value, 0, #DIFFICULTY.Levels - 1)
	UpdateGlobals()
	local info = DIFFICULTY.GetLevelInfo()
	PrintMessage(HUD_PRINTTALK, "[Difficulty] Difficulty is now " .. info.name .. " (" .. info.desc .. ").")
end

function DIFFICULTY.SetRandomizer(on)
	randomizer = on
	UpdateGlobals()
	if (on) then
		for npc in pairs(hostiles) do
			if (IsValid(npc)) then Pacify(npc) end
		end
		DIFFICULTY.QueueExistingNPCs()
		PrintMessage(HUD_PRINTTALK, "[Difficulty] Randomizer is on.")
	else
		PrintMessage(HUD_PRINTTALK, "[Difficulty] Randomizer is off.")
	end
end

hook.Add("InitPostEntity", "CoopDifficulty", UpdateGlobals)

-- Script targets

local function IsScriptEntity(class)
	return class == "scripted_sequence" || class == "aiscripted_schedule" || class == "logic_choreographed_scene"
		|| class == "ai_script_conditions" || string.sub(class, 1, 8) == "ai_goal_"
end

local function AddScriptTarget(value)
	value = string.lower(string.Trim(tostring(value)))
	if (value == "" || string.sub(value, 1, 1) == "!") then return end

	if (string.sub(value, -1) == "*") then
		table.insert(scriptPrefixes, string.sub(value, 1, -2))
	else
		scriptTargets[value] = true
	end
end

local function IsClassName(value)
	value = string.lower(value)
	return string.sub(value, 1, 4) == "npc_" || string.sub(value, 1, 8) == "monster_" || value == "player"
end

local function MatchesScript(str)
	if (str == "") then return false end
	if (scriptTargets[str]) then return true end
	for _, prefix in ipairs(scriptPrefixes) do
		if (string.sub(str, 1, #prefix) == prefix) then return true end
	end
	return false
end

hook.Add("EntityKeyValue", "CoopDifficulty", function(ent, key, value)
	local class = ent:GetClass()
	local lkey = string.lower(key)

	if (TIER_OF[class]) then
		if (string.sub(lkey, 1, 2) == "on") then
			ent.coopOutputs = ent.coopOutputs || {}
			table.insert(ent.coopOutputs, { key, value })
		else
			ent.coopKeyValues = ent.coopKeyValues || {}
			ent.coopKeyValues[lkey] = value
		end
	elseif (SCRIPT_KEYS[lkey] && IsScriptEntity(class)) then
		AddScriptTarget(value)
	elseif (NAME_KEYS[class] && NAME_KEYS[class][lkey] && !IsClassName(value)) then
		AddScriptTarget(value)
	end
end)

-- NPC changes

local function IsMakerChild(npc)
	local owner = npc:GetOwner()
	return IsValid(owner) && string.sub(owner:GetClass(), -6) == "_maker"
end

local function IsFriendly(npc)
	if (npc.coopConverted) then return false end

	local ply = player.GetAll()[1]
	if (IsValid(ply)) then return npc:Disposition(ply) == D_LI end
	return FRIENDLY_CLASSIFY[npc:Classify()] == true
end

local function CanAlter(npc, kind)
	if (npc:GetNPCState() == NPC_STATE_SCRIPT) then return false end
	if (npc:HasSpawnFlags(SF_WAIT_FOR_SCRIPT) || npc:HasSpawnFlags(SF_TEMPLATE)) then return false end
	if (IsValid(npc:GetParent()) || IsFriendly(npc)) then return false end
	if (MatchesScript(string.lower(npc:GetName())) || MatchesScript(npc:GetClass())) then return false end
	-- Named map NPCs may be driven by inputs that only make sense for their own class
	if (kind == "randomize" && npc:GetName() != "" && !IsMakerChild(npc)) then return false end

	return hook.Run("CoopShouldAlterNPC", npc, kind) != false
end

-- For clones and replacements of a class that's friendly by default
local function MakeHostile(npc)
	npc.coopConverted = true
	npc:AddRelationship("player D_HT 99")

	for _, other in ipairs(ents.GetAll()) do
		if (other != npc && other:IsNPC() && IsFriendly(other)) then
			npc:AddEntityRelationship(other, D_HT, 99)
			other:AddEntityRelationship(npc, D_HT, 99)
		end
	end

	hostiles[npc] = true
	if (randomizer) then Pacify(npc) end
end

local function SuitsTier(npc, tier)
	return tier == "boss" || (npc:Classify() != CLASS_PLAYER_ALLY_VITAL && npc:GetMaxHealth() <= MAX_RANDOM_HEALTH)
end

local LIFT = Vector(0, 0, 4)
local SPOT_PADDING = Vector(8, 8, 0)
local CLONE_RINGS = { 1.25, 2, 3 } -- Distances from the original, in multiples of its width

local function IsSpawnPoint(ent)
	local class = ent:GetClass()
	return string.sub(class, -6) == "_maker" || class == "info_npc_spawn_destination"
end

-- Clones also stay off spawner origins, since a spawner won't spawn while something stands on it
local function SpotFree(pos, mins, maxs, ignore, avoidSpawners)
	local tr = util.TraceHull({ start = pos + LIFT, endpos = pos + LIFT, mins = mins, maxs = maxs, mask = MASK_NPCSOLID, filter = ignore })
	if (tr.Hit || tr.StartSolid) then return false end

	-- The trace skips non-solid NPCs, like ones the gamemode is mid-way through replacing
	for _, ent in ipairs(ents.FindInBox(pos + mins - SPOT_PADDING, pos + maxs + SPOT_PADDING)) do
		if (!table.HasValue(ignore, ent) && (ent:IsNPC() || ent:IsPlayer() || (avoidSpawners && IsSpawnPoint(ent)))) then
			return false
		end
	end

	return true
end

local function FindCloneSpot(npc)
	local mins, maxs = npc:OBBMins(), npc:OBBMaxs()
	local origin = npc:GetPos()
	local mid = Vector(0, 0, maxs.z * 0.5)
	local width = math.max(maxs.x - mins.x, maxs.y - mins.y)

	for _, ring in ipairs(CLONE_RINGS) do
		local first = math.random(0, 7)
		for i = 0, 7 do
			local pos = origin + Angle(0, (first + i) * 45, 0):Forward() * width * ring

			local wall = util.TraceLine({ start = origin + mid, endpos = pos + mid, mask = MASK_NPCSOLID_BRUSHONLY })
			if (!wall.Hit) then
				local ground = util.TraceLine({ start = pos + mid, endpos = pos - Vector(0, 0, 48), mask = MASK_NPCSOLID_BRUSHONLY })
				if (ground.Hit && ground.HitNormal.z >= 0.7 && SpotFree(ground.HitPos, mins, maxs, { npc }, true)) then
					return ground.HitPos
				end
			end
		end
	end
end

local function CopySharedKeys(src, dst, sameClass, randomLoadout)
	local kv = src.coopKeyValues || {}
	for _, key in ipairs(COPY_KEYS) do
		if (kv[key]) then dst:SetKeyValue(key, kv[key]) end
	end

	local squad = kv.squadname || src:GetKeyValues().squadname
	if (isstring(squad) && squad != "") then
		dst:SetKeyValue("squadname", squad)
	end

	local flags = src:GetSpawnFlags()
	if (sameClass) then
		flags = bit.band(flags, bit.bnot(SF_TEMPLATE))
	else
		flags = bit.band(flags, GENERIC_SPAWNFLAGS)
	end
	dst:SetKeyValue("spawnflags", tostring(flags))

	local loadout = NPC_LOADOUTS[dst:GetClass()]
	if (randomLoadout && loadout) then
		for key, values in pairs(loadout) do
			dst:SetKeyValue(key, table.Random(values))
		end
	elseif (sameClass) then
		local wep = src:GetActiveWeapon()
		if (IsValid(wep)) then dst:SetKeyValue("additionalequipment", wep:GetClass()) end
	end

	dst.chealth = src.chealth
end

local function Randomize(npc)
	local tier = TIER_OF[npc:GetClass()]
	local pool = table.Copy(DIFFICULTY.Tiers[tier])
	local pos = npc:GetPos()

	for attempt = 1, 3 do
		if (#pool == 0) then break end

		local class = table.remove(pool, math.random(#pool))
		local sameClass = class == npc:GetClass()
		-- Classes with a loadout respawn even as themselves so their weapon is still rerolled
		if (sameClass && !NPC_LOADOUTS[class]) then return npc end

		if (!unavailable[class]) then
			local ne = ents.Create(class)
			if (!IsValid(ne)) then
				unavailable[class] = true
			else
				ne.coopSpawned = true
				ne:SetPos(pos)
				ne:SetAngles(npc:GetAngles())
				if (sameClass) then ne:SetKeyValue("model", npc:GetModel()) end
				CopySharedKeys(npc, ne, sameClass, true)
				ne:Spawn()
				ne:Activate()

				if (!SuitsTier(ne, tier)) then
					unavailable[class] = true
				elseif (SpotFree(pos, ne:OBBMins(), ne:OBBMaxs(), { npc, ne }, false)) then
					ne:SetName(npc:GetName())
					for _, output in ipairs(npc.coopOutputs || {}) do
						ne:SetKeyValue(output[1], output[2])
					end

					-- The spawner must hear about the replacement's death, not the original's removal
					ne:SetOwner(npc:GetOwner())
					npc:SetOwner(NULL)

					local fullHealth = math.max(npc:GetMaxHealth(), npc.chealth || 0)
					if (fullHealth > 0 && npc:Health() < fullHealth) then
						local newMax = ne.chealth || ne:GetMaxHealth()
						ne.chealth = nil
						ne:SetMaxHealth(newMax)
						ne:SetHealth(math.max(1, math.Round(newMax * npc:Health() / fullHealth)))
					end

					ne.coopRandomized = true
					ne.coopClones = npc.coopClones
					for _, clone in ipairs(ne.coopClones || {}) do
						clone.coopCloneOf = ne
					end
					local parent = npc.coopCloneOf
					if (IsValid(parent)) then
						ne.coopCloneOf = parent
						for i, clone in ipairs(parent.coopClones || {}) do
							if (clone == npc) then parent.coopClones[i] = ne end
						end
					end

					npc:Remove()

					if (!HOSTILE_CLASSIFY[ne:Classify()]) then MakeHostile(ne) end
					return ne
				end

				ne:Remove()
			end
		end
	end

	return npc
end

-- Clones have no name, outputs or owner, so map logic and spawner counts only ever see the original
local function Clone(npc)
	local pos = FindCloneSpot(npc)
	if (!pos) then return end

	local clone = ents.Create(npc:GetClass())
	if (!IsValid(clone)) then return end

	clone.coopSpawned = true
	clone:SetPos(pos)
	clone:SetAngles(npc:GetAngles())
	clone:SetKeyValue("model", npc:GetModel())
	CopySharedKeys(npc, clone, true, randomizer)
	clone:Spawn()
	clone:Activate()
	clone:SetSkin(npc:GetSkin())

	if (!HOSTILE_CLASSIFY[clone:Classify()]) then MakeHostile(clone) end

	clone.coopCloneOf = npc
	npc.coopClones = npc.coopClones || {}
	table.insert(npc.coopClones, clone)
end

local function ProcessNPC(npc)
	if (!IsValid(npc) || !npc:IsNPC()) then return end

	if (HOSTILE_CLASSIFY[npc:Classify()]) then
		hostiles[npc] = true
		if (randomizer) then Pacify(npc) end
	elseif (IsFriendly(npc)) then
		for other in pairs(hostiles) do
			if (IsValid(other) && other.coopConverted) then
				npc:AddEntityRelationship(other, D_HT, 99)
				other:AddEntityRelationship(npc, D_HT, 99)
			end
		end
	end

	if (npc.coopSpawned || !TIER_OF[npc:GetClass()]) then return end

	if (randomizer && CanAlter(npc, "randomize")) then
		npc = Randomize(npc)
	end

	if (TIER_OF[npc:GetClass()] != "boss" && math.random() < DIFFICULTY.GetLevelInfo().extraChance
		&& CountHostiles() < MAX_HOSTILES && CanAlter(npc, "clone")) then
		Clone(npc)
	end
end

-- NPCs alive when the randomizer turned on wait here until no player is looking at them
local pendingSwaps = {}

local function SeenByPlayer(npc)
	local center = npc:WorldSpaceCenter()
	for _, ply in ipairs(player.GetAll()) do
		local dir = (center - ply:EyePos()):GetNormalized()
		if (ply:GetAimVector():Dot(dir) > 0.5 && ply:IsLineOfSightClear(center)) then return true end
	end
	return false
end

local function SweepPending()
	for npc in pairs(pendingSwaps) do
		if (!IsValid(npc) || !randomizer) then
			pendingSwaps[npc] = nil
		elseif (!SeenByPlayer(npc)) then
			pendingSwaps[npc] = nil
			if (CanAlter(npc, "randomize")) then Randomize(npc) end
		end
	end

	if (next(pendingSwaps) == nil) then timer.Remove("CoopRandomizerSweep") end
end

function DIFFICULTY.QueueExistingNPCs()
	for _, npc in ipairs(ents.GetAll()) do
		if (npc:IsNPC() && TIER_OF[npc:GetClass()] && !npc.coopRandomized && (!npc.coopSpawned || npc.coopCloneOf)) then
			pendingSwaps[npc] = true
		end
	end

	timer.Create("CoopRandomizerSweep", 2, 0, SweepPending)
	SweepPending()
end

hook.Add("OnEntityCreated", "CoopDifficulty", function(ent)
	local class = ent:GetClass()
	if (string.sub(class, 1, 4) != "npc_" && string.sub(class, 1, 8) != "monster_") then return end

	-- Runs after the gamemode's own 0.1s NPC replacement
	timer.Simple(0.15, function() ProcessNPC(ent) end)
end)

hook.Add("EntityRemoved", "CoopDifficulty", function(ent)
	hostiles[ent] = nil
end)

-- AddOutput would let map logic see a clone
local NO_FORWARD = { addoutput = true }

hook.Add("AcceptInput", "CoopDifficulty", function(ent, input, activator, caller, value)
	if (!ent.coopClones || NO_FORWARD[string.lower(input)]) then return end

	for _, clone in ipairs(ent.coopClones) do
		if (IsValid(clone)) then
			clone:Fire(input, value || "", 0, activator, caller)
		end
	end
end)

-- Voting

local requests = { difficulty = {}, randomizer = {} }

local function FindLevel(name)
	for i, info in ipairs(DIFFICULTY.Levels) do
		if (string.lower(info.name) == name) then return i - 1 end
	end
end

local KINDS = {
	difficulty = {
		usage = "!votedifficulty normal|hard|insane",
		parse = function(arg) return FindLevel(arg || "") end,
		get = DIFFICULTY.GetLevel,
		set = DIFFICULTY.SetLevel,
		describe = function(value) return DIFFICULTY.Levels[value + 1].name .. " difficulty" end,
		already = function(value) return "Difficulty is already " .. DIFFICULTY.Levels[value + 1].name .. "." end,
	},
	randomizer = {
		usage = "!randomizer on|off",
		parse = function(arg)
			if (!arg) then return !randomizer end
			if (arg == "on") then return true end
			if (arg == "off") then return false end
		end,
		get = DIFFICULTY.RandomizerOn,
		set = DIFFICULTY.SetRandomizer,
		describe = function(value) return "the randomizer " .. (value && "on" || "off") end,
		already = function(value) return "The randomizer is already " .. (value && "on" || "off") .. "." end,
	},
}

local function ActivePlayerCount()
	local count = 0
	for _, ply in ipairs(player.GetHumans()) do
		if (!ply.IsAFK) then count = count + 1 end
	end
	return math.max(count, 1)
end

local function Tell(ply, text)
	ply:PrintMessage(HUD_PRINTTALK, "[Difficulty] " .. text)
end

function DIFFICULTY.Request(ply, kind, arg)
	local info = KINDS[kind]
	local value = info.parse(arg)

	if (value == nil) then return Tell(ply, "Usage: " .. info.usage) end
	if (value == info.get()) then return Tell(ply, info.already(value)) end
	if (RTV && (RTV.InVote || RTV.ChangingMaps)) then return Tell(ply, "Wait for the map vote to finish.") end

	local kindRequests = requests[kind]
	if (kindRequests[ply] == value) then return Tell(ply, "You have already asked for " .. info.describe(value) .. ".") end
	kindRequests[ply] = value

	local count = 0
	for other, wanted in pairs(kindRequests) do
		if (!IsValid(other)) then
			kindRequests[other] = nil
		elseif (wanted == value) then
			count = count + 1
		end
	end

	local active = ActivePlayerCount()
	local needed = active == 1 && 1 || math.max(math.ceil(active * REQUEST_RATIO), 2)
	PrintMessage(HUD_PRINTTALK, "[Difficulty] " .. ply:Nick() .. " wants " .. info.describe(value) .. ". (" .. count .. "/" .. needed .. ")")

	if (count >= needed) then
		requests[kind] = {}
		info.set(value)
	end
end

local CHAT_COMMANDS = {}
for word, kind in pairs({
	changedifficulty = "difficulty",
	votedifficulty = "difficulty",
	difficulty = "difficulty",
	voterandomizer = "randomizer",
	randomizer = "randomizer",
}) do
	CHAT_COMMANDS["!" .. word] = kind
	CHAT_COMMANDS["/" .. word] = kind
end

hook.Add("PlayerSay", "CoopDifficulty", function(ply, text)
	local words = {}
	for word in string.gmatch(string.lower(text), "%S+") do
		table.insert(words, word)
	end

	local kind = CHAT_COMMANDS[words[1] || ""]
	if (kind) then
		DIFFICULTY.Request(ply, kind, words[2])
		return ""
	end
end)
