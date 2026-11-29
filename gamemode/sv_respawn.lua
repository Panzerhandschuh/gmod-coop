local RESPAWN_PENALTY_DECAY_TIME = 60 -- Seconds alive per penalty step removed
local DEATH_CAM_TIME = 2
local FORCE_DUCK_TIME = 0.5 -- Long enough to finish crouching
local SPAWN_VIEW_OFFSET = Vector(0, 0, 36)

local SPAWN_OFFSETS = {}
for _, dist in ipairs({ 64, 128 }) do
	for i = 0, 7 do
		local yaw = math.rad(i * 45)
		table.insert(SPAWN_OFFSETS, Vector(math.cos(yaw), math.sin(yaw), 0) * dist)
	end
end

-- Counted in steps, so the penalty carries over between difficulties
local function TakeRespawnDelay(ply, addPenalty)
	local info = DIFFICULTY.GetLevelInfo()
	local maxSteps = math.floor((info.respawnMax - info.respawn) / info.respawnStep)
	local penalty = math.min(ply.coopRespawnPenalty || 0, maxSteps)
	local aliveTime = (ply.coopAliveTime || 0) + (ply.coopAliveSince && CurTime() - ply.coopAliveSince || 0)
	ply.coopAliveSince = nil

	local steps = math.floor(aliveTime / RESPAWN_PENALTY_DECAY_TIME)
	penalty = math.max(penalty - steps, 0)
	-- Time alive without a penalty doesn't bank against future ones
	ply.coopAliveTime = penalty > 0 && aliveTime - steps * RESPAWN_PENALTY_DECAY_TIME || 0

	local delay = info.respawn + penalty * info.respawnStep
	if (addPenalty) then
		penalty = math.min(penalty + 1, maxSteps)
	end
	ply.coopRespawnPenalty = penalty

	return delay
end

function IsRespawnTarget(ply, target)
	return IsValid(target) && target:IsPlayer() && target != ply && target:Alive()
end

function IsDeathSpectating(ply)
	return !ply:Alive() && !IsSpec(ply) && ply:GetObserverMode() == OBS_MODE_CHASE
end

local function IsUsableSpawn(spawn)
	return IsValid(spawn) && !spawn.disabled
end

local function IsSpawnView(ent)
	return IsValid(ent) && ent:GetClass() == "coop_spawn_view"
end

function IsWatchingSpawn(ply)
	local target = ply:GetObserverTarget()
	return IsDeathSpectating(ply) && IsSpawnView(target) && IsUsableSpawn(target.coopSpawn)
end

function GetSpectatedPlayer(ply)
	local mode = ply:GetObserverMode()
	if (mode != OBS_MODE_CHASE && mode != OBS_MODE_IN_EYE) then
		return nil
	end

	local target = ply:GetObserverTarget()
	if (IsRespawnTarget(ply, target)) then
		return target
	end
end

function SetRespawnHud(ply, time)
	ply:SetNWFloat("CoopRespawnTime", time || 0)
end

function RespawnPlayer(ply)
	ply.coopRespawnTarget = SPAWN_AT_PLAYERS && GetSpectatedPlayer(ply) || nil
	ply.coopRespawnSpawn = IsWatchingSpawn(ply) && ply:GetObserverTarget().coopSpawn || nil
	ply:Spawn()
end

local function WatchPlayer(ply, target)
	ply:Spectate(OBS_MODE_CHASE)
	ply:SpectateEntity(target)
end

-- Spawn points aren't sent to clients, so they can't be chased
local function GetSpawnView(spawn)
	local view = spawn.coopSpawnView
	if (!IsValid(view)) then
		view = ents.Create("coop_spawn_view")
		view:Spawn()
		view.coopSpawn = spawn
		spawn.coopSpawnView = view
	end

	view:SetPos(spawn:GetPos() + SPAWN_VIEW_OFFSET)
	return view
end

local function WatchSpawn(ply)
	local spawn = hook.Call("PlayerSelectSpawn", GAMEMODE, ply)
	if (!IsUsableSpawn(spawn)) then
		if (ply:GetObserverMode() != OBS_MODE_ROAMING) then
			ply:Spectate(OBS_MODE_ROAMING)
		end
		return
	end

	ply:Spectate(OBS_MODE_CHASE)
	ply:SpectateEntity(GetSpawnView(spawn))
	ply:SetEyeAngles(Angle(0, spawn:GetAngles().y, 0))
end

-- Alive players, then the map spawn. dir is 1 for next, -1 for previous
function CycleDeathSpectate(ply, dir)
	local alive = GetAlivePlayers()
	local count = #alive + 1
	local target = ply:GetObserverTarget()
	local index = IsSpawnView(target) && count || 0
	for i, p in ipairs(alive) do
		if (p == target) then
			index = i
		end
	end

	if (index == 0) then
		index = dir > 0 && count || 1
	end

	index = (index - 1 + dir) % count + 1
	if (index > #alive) then
		WatchSpawn(ply)
	else
		WatchPlayer(ply, alive[index])
	end
end

local function UpdateDeathSpectate(ply)
	if (CurTime() < (ply.coopDeathCamEnd || 0) || GetSpectatedPlayer(ply) || IsWatchingSpawn(ply)) then
		return
	end

	local target = ply:GetObserverTarget()
	local nextPlayer = GetNextAlivePlayer(target)
	-- A spawn view whose spawn was disabled moves to another spawn, not to a player
	if (IsValid(nextPlayer) && !IsSpawnView(target)) then
		WatchPlayer(ply, nextPlayer)
	elseif (ply:GetObserverMode() != OBS_MODE_ROAMING) then
		WatchSpawn(ply)
	end
end

function GM:PlayerDeath(ply, inflictor, attacker)
	self.BaseClass.PlayerDeath(self, ply, inflictor, attacker)

	ply.NextSpawnTime = CurTime() + TakeRespawnDelay(ply, !ply.coopSpectateKill)
	ply.coopDeathCamEnd = CurTime() + DEATH_CAM_TIME
	SetRespawnHud(ply, ply.NextSpawnTime)
end

function GM:PlayerDeathThink(ply)
	if (IsSpec(ply)) then
		return
	end

	UpdateDeathSpectate(ply)
	if (CurTime() >= (ply.NextSpawnTime || 0)) then
		RespawnPlayer(ply)
	end
end

local function IsClearSpot(ply, pos)
	local mins, maxs = ply:GetHull()
	local tr = util.TraceHull({ start = pos, endpos = pos, mins = mins, maxs = maxs, mask = MASK_PLAYERSOLID, filter = player.GetAll() })
	return !tr.Hit
end

-- A player stuck standing in a vent's ceiling can't fall to its floor
local function DropToFloor(ply, pos)
	local mins, maxs = ply:GetHullDuck()
	local tr = util.TraceHull({ start = pos, endpos = pos - Vector(0, 0, 256), mins = mins, maxs = maxs, mask = MASK_PLAYERSOLID, filter = player.GetAll() })
	return (tr.Hit && !tr.StartSolid) && tr.HitPos || pos
end

local function ForceDuck(ply)
	ply:SetNWFloat("CoopForceDuck", CurTime() + FORCE_DUCK_TIME)
end

-- For players moved somewhere they may not have room to stand, like a vent
function CrouchIfBlocked(ply)
	local pos = ply:GetPos()
	if (!IsClearSpot(ply, pos)) then
		ply:SetPos(DropToFloor(ply, pos))
		ForceDuck(ply)
	end
end

local function FindSpotNear(ply, target)
	local origin = target:GetPos()
	local vehicle = target:GetVehicle()
	if (!IsValid(vehicle) && IsClearSpot(ply, origin)) then
		return origin
	end

	local filter = player.GetAll()
	if (IsValid(vehicle)) then
		table.insert(filter, vehicle)
	end

	local eyeHeight = Vector(0, 0, 32)
	for _, offset in ipairs(SPAWN_OFFSETS) do
		local pos = origin + offset
		-- Don't pick a spot on the other side of a wall
		local los = util.TraceLine({ start = origin + eyeHeight, endpos = pos + eyeHeight, mask = MASK_PLAYERSOLID, filter = filter })
		if (!los.Hit && IsClearSpot(ply, pos)) then
			return pos
		end
	end

	return origin
end

local spawnMarker

function SelectRespawnSpot(ply)
	local spawn = ply.coopRespawnSpawn
	ply.coopRespawnSpawn = nil

	local target = ply.coopRespawnTarget
	if (!IsRespawnTarget(ply, target)) then
		ply.coopRespawnTarget = nil
		return IsUsableSpawn(spawn) && spawn || nil
	end

	if (!IsValid(spawnMarker)) then
		spawnMarker = ents.Create("info_target")
		spawnMarker:Spawn()
	end

	local pos = FindSpotNear(ply, target)
	if (!IsClearSpot(ply, pos)) then
		pos = DropToFloor(ply, pos)
		ply.coopCrouchSpot = pos
	else
		ply.coopCrouchSpot = nil
	end

	spawnMarker:SetPos(pos)
	spawnMarker:SetAngles(Angle(0, target:EyeAngles().y, 0))
	return spawnMarker
end

local function GiveWeapon(ply, class)
	local ent = ply:Give(class)
	timer.Simple(0.1, function()
		-- Refused pickups are left in the world
		if (IsValid(ent) && !IsValid(ent:GetOwner())) then
			ent:Remove()
		end
	end)
end

local function RecordClassWeapons(ply)
	ply.coopClassWeapons = {}
	for _, wep in ipairs(ply:GetWeapons()) do
		ply.coopClassWeapons[wep:GetClass()] = true
	end
end

local function HoldsClassWeapon(ply)
	for _, wep in ipairs(ply:GetWeapons()) do
		if ((ply.coopClassWeapons || {})[wep:GetClass()]) then
			return true
		end
	end
	return false
end

-- Weapons the target picked up this life, as this player's class weapons for the same slots
local function CopyLoadout(ply, target)
	-- Peak ammo only for weapons held
	local peak = target.coopPeakAmmo || {}
	local function TargetAmmo(ammo)
		local id = isnumber(ammo) && ammo || game.GetAmmoID(ammo)
		return math.max(target:GetAmmoCount(id), peak[id] || 0)
	end

	for slot in pairs(target.coopPickedUpSlots || {}) do
		local class = GetClassWeapon(ply, slot)
		-- Only slots the target still has a weapon for
		if (target:HasWeapon(GetClassWeapon(target, slot)) && !ply:HasWeapon(class)) then
			GiveWeapon(ply, class)
		end
	end

	for _, wep in ipairs(target:GetWeapons()) do
		local slot = GetSlotWeapon(target, wep:GetClass())
		local class = GetClassWeapon(ply, slot)
		if (!ply:HasWeapon(class)) then
			continue
		end

		-- The same share of each class's max, as classes fill a slot's ammo type differently
		local ammo = GetSlotAmmo(slot)
		local targetAmmo = ammo && GetReplacementAmmoType(target, ammo)
		local plyAmmo = ammo && GetReplacementAmmoType(ply, ammo)
		local targetMax = ammo && GetMaxAmmo(target, targetAmmo)
		local plyMax = ammo && GetMaxAmmo(ply, plyAmmo)
		-- Energy weapons hold their ammo in the clip
		if (targetMax && plyMax && !GetEnergyWeapon(target, targetAmmo) && !GetEnergyWeapon(ply, plyAmmo)) then
			local count = math.min(math.ceil(TargetAmmo(targetAmmo) / targetMax * plyMax), plyMax)
			if (count > ply:GetAmmoCount(plyAmmo)) then
				ply:SetAmmo(count, plyAmmo)
			end
		end

		local secondary = wep:GetSecondaryAmmoType()
		if (class == wep:GetClass() && secondary >= 0 && TargetAmmo(secondary) > ply:GetAmmoCount(secondary)) then
			ply:SetAmmo(TargetAmmo(secondary), secondary)
		end
	end

	local active = target:GetActiveWeapon()
	if (IsValid(active)) then
		local class = GetClassWeapon(ply, GetSlotWeapon(target, active:GetClass()))
		if (ply:HasWeapon(class)) then
			ply:SelectWeapon(class)
		end
	end
end

local function GiveClassLoadout(gm, ply)
	ply.coopGivingLoadout = true
	local result = gm.BaseClass.PlayerLoadout(gm, ply)
	ply.coopGivingLoadout = nil
	RecordClassWeapons(ply)
	return result
end

-- Slots of weapons picked up this life, including ones that only gave ammo
hook.Add("PlayerCanPickupWeapon", "CoopPickedUpSlots", function(ply, wep)
	if (ply.coopPickedUpSlots && !ply.coopGivingLoadout) then
		ply.coopPickedUpSlots[GetSlotWeapon(ply, wep:GetClass())] = true
	end
end)

-- Spawning at a player mustn't dodge a map that strips weapons at its spawns
function GM:PlayerLoadout(ply)
	ply.coopPickedUpSlots = {}
	local target = ply.coopRespawnTarget
	if (!IsRespawnTarget(ply, target)) then
		return GiveClassLoadout(self, ply)
	end

	-- A target without any of its class weapons had them stripped by the map
	if (HoldsClassWeapon(target)) then
		GiveClassLoadout(self, ply)
	else
		ply:RemoveAllAmmo()
		ply:StripWeapons()
		ply.coopClassWeapons = {}
	end

	CopyLoadout(ply, target)
	return true
end

function FinishRespawn(ply)
	ply.coopSpawnedAtPlayer = IsRespawnTarget(ply, ply.coopRespawnTarget)
	ply.coopRespawnTarget = nil
	ply.coopAliveSince = CurTime()
	ply.coopPeakAmmo = {}
	SetRespawnHud(ply, 0)

	local crouchSpot = ply.coopCrouchSpot
	ply.coopCrouchSpot = nil
	if (crouchSpot) then
		-- Spawning lifts players off the floor, and they can't crouch until they're back on it
		timer.Simple(0, function()
			if (IsValid(ply) && ply:Alive()) then
				ply:SetPos(crouchSpot)
				ForceDuck(ply)
			end
		end)
	end
end

-- Most ammo of each type held this life
hook.Add("Think", "CoopPeakAmmo", function()
	for _, ply in ipairs(player.GetAll()) do
		local peak = ply.coopPeakAmmo
		if (peak && ply:Alive()) then
			for ammoID, count in pairs(ply:GetAmmo()) do
				if (count > (peak[ammoID] || 0)) then
					peak[ammoID] = count
				end
			end
		end
	end
end)
