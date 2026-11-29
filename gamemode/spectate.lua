function StartSpectate(ply)
	ply.coopSpectateKill = true
	ply:Kill()
	ply.coopSpectateKill = nil
	SetRespawnHud(ply, 0)

	local alive = GetAlivePlayers()
	if (#alive < 1) then
		ply:Spectate(OBS_MODE_ROAMING)
		ply.spec_mode = OBS_MODE_ROAMING
		ply:SpectateEntity(nil)
		return
	end
	
	local target = table.Random(alive)
	if (IsValid(target)) then
		ply:Spectate(OBS_MODE_CHASE)
		ply.spec_mode = OBS_MODE_CHASE
		ply:SpectateEntity(target)
	end
end

function StopSpectate(ply)
	ply.spec_mode = OBS_MODE_NONE
	if (CurTime() < (ply.NextSpawnTime || 0)) then
		SetRespawnHud(ply, ply.NextSpawnTime)
		return
	end

	RespawnPlayer(ply)
end

function GM:PlayerSay(sender, text, teamChat)
	local full = string.lower(text)
	local cmd = string.sub(full, 1, 9)
	local cmd2 = string.sub(full, 1, 5)
	if (cmd == "!spectate" || cmd == "/spectate" || cmd2 == "!spec" || cmd2 == "/spec") then
		if (!IsSpec(sender)) then
			StartSpectate(sender)
		else
			StopSpectate(sender)
		end
		return ""
	end
	return text
end

concommand.Add("spectate", function(ply)
	if (!IsSpec(ply)) then
		StartSpectate(ply)
	else
		StopSpectate(ply)
	end
end)

function GM:KeyPress(ply, key)
	if (!IsValid(ply)) then
		return
	end

	if (IsDeathSpectating(ply)) then
		if (key == IN_ATTACK) then
			CycleDeathSpectate(ply, 1)
		elseif (key == IN_ATTACK2) then
			CycleDeathSpectate(ply, -1)
		end
		return
	end

	if (!IsSpec(ply)) then 
		return
	end
	
	local alive = GetAlivePlayers()
	if (#alive < 1) then
		return
	end
	
	-- Spectator keys
	if (key == IN_ATTACK) then -- Spectate next guy
		local target = GetNextAlivePlayer(ply:GetObserverTarget())
		ply:Spectate(ply:GetObserverMode())
		ply:SpectateEntity(target)
		
		if IsValid(target) then
			ply:SetPos(target:EyePos())
		end
	elseif key == IN_ATTACK2 then -- Change spectate mode
		if (ply.spec_mode == OBS_MODE_ROAMING) then
			ply.spec_mode = OBS_MODE_CHASE
		elseif (ply.spec_mode == OBS_MODE_CHASE) then
			ply.spec_mode = OBS_MODE_IN_EYE
		else -- Current in eye or some other mode, default to roaming
			ply.spec_mode = OBS_MODE_ROAMING
		end
		ply:Spectate(ply.spec_mode)
	end
end

function IsSpec(ply)
	if (ply.spec_mode == nil) then
		return false
	end
	return ply.spec_mode != OBS_MODE_NONE
end

function GetAlivePlayers()
   local alive = {}
   for k, p in pairs(player.GetAll()) do
      if (IsValid(p) and p:Alive()) then
         table.insert(alive, p)
      end
   end

   return alive
end

function GetNextAlivePlayer(ply)
   local alive = GetAlivePlayers()

   if #alive < 1 then return nil end

   local prev = nil
   local choice = nil

   if IsValid(ply) then
      for k,p in pairs(alive) do
         if prev == ply then
            choice = p
         end

         prev = p
      end
   end

   if not IsValid(choice) then
      choice = alive[1]
   end

   return choice
end