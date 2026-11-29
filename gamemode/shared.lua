include("player_class/player_coop.lua")
include("rtv/config.lua")
include("tpmenu/config.lua")
include("newstam.lua")
include("timer.lua")

GM.Name = "Coop"
GM.Author = "N/A"
GM.Email = "N/A"
GM.Website = "N/A"

DeriveGamemode("base") 
DEFINE_BASECLASS("gamemode_base")

-- Teleporting would break puzzle maps, so players respawn at the map spawns there
SPAWN_AT_PLAYERS = !string.match(game.GetMap(), "puzzle")

-- Death spectators chase this to respawn at a map spawn
local SPAWN_VIEW = { Type = "anim", Base = "base_anim" }

function SPAWN_VIEW:Initialize()
	self:SetModel("models/hunter/blocks/cube025x025x025.mdl")
	self:SetSolid(SOLID_NONE)
	self:SetMoveType(MOVETYPE_NONE)
	self:DrawShadow(false)
end

function SPAWN_VIEW:UpdateTransmitState()
	return TRANSMIT_ALWAYS
end

function SPAWN_VIEW:Draw()
end

scripted_ents.Register(SPAWN_VIEW, "coop_spawn_view")

-- Once crouched, the engine keeps players crouched until there's room to stand.
-- Crouching in the air raises the player, which can push them up through a vent's ceiling.
hook.Add("StartCommand", "CoopForceDuck", function(ply, cmd)
	if (CurTime() < ply:GetNWFloat("CoopForceDuck", 0) && ply:IsOnGround()) then
		cmd:AddKey(IN_DUCK)
	end
end)

local REPLACE_ENTS = {}
REPLACE_ENTS["npc_gargantua"] = "monster_gargantua"
REPLACE_ENTS["npc_alien_grunt"] = "monster_alien_grunt"
REPLACE_ENTS["npc_hassassin"] = "monster_human_assassin"
REPLACE_ENTS["npc_houndeye"] = "monster_houndeye"
REPLACE_ENTS["npc_bullsquid"] = "monster_bullchicken"
REPLACE_ENTS["npc_hgrunt"] = "monster_human_grunt"
REPLACE_ENTS["npc_defender"] = "npc_hunter"
--REPLACE_ENTS["monster_bigmomma"] = "npc_antlionguard"

for k,_ in pairs(REPLACE_ENTS) do
	scripted_ents.Register({Type="ai", Base="base_ai"}, k)
end

function GM:ShouldCollide(ent1,ent2)
	if (ent1:IsValid() && ent2:IsValid()) then
		if (ent1:IsPlayer() && ent2:IsPlayer()) then
			return false
		end
	end
	
	return true
end

if(file.Exists("coop/gamemode/mapfixes/"..game.GetMap()..".lua","LUA")) then
	HOOKS = {}
	include("coop/gamemode/mapfixes/"..game.GetMap()..".lua")
	for k,v in pairs(HOOKS) do
		hook.Add(k,k.."_"..game.GetMap(),v)
	end
end