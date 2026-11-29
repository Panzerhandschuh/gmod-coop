local TEXT_COLOR = Color(255, 255, 255, 255)

hook.Add("HUDPaint", "CoopRespawnTimer", function()
	local ply = LocalPlayer()
	if (!IsValid(ply) || ply:Alive()) then return end

	local respawnTime = ply:GetNWFloat("CoopRespawnTime", 0)
	if (respawnTime <= 0) then return end

	local remaining = math.ceil(respawnTime - CurTime())
	local status = remaining > 0 && "Respawning in " .. remaining || "Respawning..."

	local target = ply:GetObserverTarget()
	local mode = ply:GetObserverMode()
	if (IsValid(target) && mode == OBS_MODE_CHASE) then
		if (target:IsPlayer() && target:Alive()) then
			status = status .. (SPAWN_AT_PLAYERS && " at " || " | Spectating ") .. target:Nick()
		elseif (target:GetClass() == "coop_spawn_view") then
			status = status .. " at map spawn"
		end
	end

	local w, h = ScrW(), ScrH()
	draw.RoundedBox(8, (w / 2) - 225, h - 245, 450, 50, Color(0, 0, 0, 100))
	draw.SimpleText(status, "CloseCaption_Bold", w / 2, h - 220, TEXT_COLOR, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end)
