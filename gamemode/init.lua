AddCSLuaFile("cl_init.lua")
AddCSLuaFile("shared.lua")
AddCSLuaFile("spectate.lua")
AddCSLuaFile("newstam.lua")
AddCSLuaFile("rtv/config.lua")
AddCSLuaFile("rtv/cl_rtv.lua")
AddCSLuaFile("tpmenu/cl_tpmenu.lua")
AddCSLuaFile("tpmenu/config.lua")
AddCSLuaFile("timer.lua")
AddCSLuaFile("cl_difficulty.lua")
AddCSLuaFile("cl_respawn.lua")

include("sv_mapseries.lua")
include("sv_entityconfig.lua")
include("shared.lua")
include("spectate.lua")
include("sv_respawn.lua")
include("sv_afk.lua")
include("sv_adverts.lua")
include("rtv/sv_rtv.lua")
include("tpmenu/sv_tpmenu.lua")
include("sv_listmaps.lua")
include("sv_syntruck.lua")
include("crowbar_dmg_fix.lua")
include("sv_difficulty.lua")

local isOC = false
if(string.find(game.GetMap(),"oc_")) then
	isOC = true
end

local function AddContent(dir)
	local f,d = file.Find("gamemodes/coop/content/"..dir.."*","MOD")

	for k,v in pairs(f) do
		resource.AddSingleFile(dir..v)
	end

	for k,v in pairs(d) do
		AddContent(dir..""..v.."/")
	end
end

AddContent("")

local ITEM_RESPAWN_TIME = 10
local WEAPON_RESPAWN_TIME = 3

local MAX_AMMO = {}

MAX_AMMO["pistol"] = 150
MAX_AMMO["357"] = 18
MAX_AMMO["smg1"] = 225
MAX_AMMO["smg1_grenade"] = 3
MAX_AMMO["ar2"] = 60
MAX_AMMO["ar2altfire"] = 3
MAX_AMMO["buckshot"] = 30
MAX_AMMO["xbowbolt"] = 10
MAX_AMMO["rpg_round"] = 5
MAX_AMMO["grenade"] = 5
MAX_AMMO["slam"] = 5

local ITEM_TO_AMMO = {}

ITEM_TO_AMMO["item_ammo_357"] = "357"
ITEM_TO_AMMO["item_ammo_357_large"] = "357"
ITEM_TO_AMMO["item_ammo_ar2"] = "ar2"
ITEM_TO_AMMO["item_ammo_ar2_large"] = "ar2"
ITEM_TO_AMMO["item_ammo_ar2_altfire"] = "ar2altfire"
ITEM_TO_AMMO["item_ammo_crossbow"] = "xbowbolt"
ITEM_TO_AMMO["item_ammo_pistol"] = "pistol"
ITEM_TO_AMMO["item_ammo_pistol_large"] = "pistol"
ITEM_TO_AMMO["item_ammo_smg1"] = "smg1"
ITEM_TO_AMMO["item_ammo_smg1_large"] = "smg1"
ITEM_TO_AMMO["item_ammo_smg1_grenade"] = "smg1_grenade"
ITEM_TO_AMMO["item_box_buckshot"] = "buckshot"
ITEM_TO_AMMO["item_rpg_round"] = "rpg_round"

local CLASS_CONFIG = {}

CLASS_CONFIG["terrorist"] = {}
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_knife"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_glock"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_deagle"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_p90"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_ak47"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_m3"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_awp"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_hegrenade"
CLASS_CONFIG["terrorist"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_m249"
CLASS_CONFIG["terrorist"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["terrorist"].MAX_AMMO = {}
CLASS_CONFIG["terrorist"].MAX_AMMO["pistol"] = 120 -- glock
CLASS_CONFIG["terrorist"].MAX_AMMO["357"] = 35 -- deagle
CLASS_CONFIG["terrorist"].MAX_AMMO["smg1"] = 200 -- p90
CLASS_CONFIG["terrorist"].MAX_AMMO["ar2"] = 120 -- ak47
CLASS_CONFIG["terrorist"].MAX_AMMO["buckshot"] = 32 -- m3
CLASS_CONFIG["terrorist"].MAX_AMMO["xbowbolt"] = 30 -- awp
CLASS_CONFIG["terrorist"].MAX_AMMO["grenade"] = 3 -- he grenade
CLASS_CONFIG["terrorist"].MAX_AMMO["ar2altfire"] = 200 -- m249
CLASS_CONFIG["terrorist"].PICKUP_AMMO = {}
CLASS_CONFIG["terrorist"].PICKUP_AMMO["pistol"] = 20 -- glock
CLASS_CONFIG["terrorist"].PICKUP_AMMO["357"] = 7 -- deagle
CLASS_CONFIG["terrorist"].PICKUP_AMMO["smg1"] = 50 -- p90
CLASS_CONFIG["terrorist"].PICKUP_AMMO["ar2"] = 30 -- ak47
CLASS_CONFIG["terrorist"].PICKUP_AMMO["buckshot"] = 8 -- m3
CLASS_CONFIG["terrorist"].PICKUP_AMMO["xbowbolt"] = 5 -- awp
CLASS_CONFIG["terrorist"].PICKUP_AMMO["grenade"] = 1 -- he grenade
CLASS_CONFIG["terrorist"].PICKUP_AMMO["ar2altfire"] = 50 -- m249
CLASS_CONFIG["terrorist"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["counterterrorist"] = {}
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_knife"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_usp"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_deagle"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_p90"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_m4a1"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_xm1014"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_scout"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_hegrenade"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_m249"
CLASS_CONFIG["counterterrorist"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["counterterrorist"].MAX_AMMO = {}
CLASS_CONFIG["counterterrorist"].MAX_AMMO["pistol"] = 100 -- usp
CLASS_CONFIG["counterterrorist"].MAX_AMMO["357"] = 35 -- deagle
CLASS_CONFIG["counterterrorist"].MAX_AMMO["smg1"] = 200 -- p90
CLASS_CONFIG["counterterrorist"].MAX_AMMO["ar2"] = 120 -- m4a1
CLASS_CONFIG["counterterrorist"].MAX_AMMO["buckshot"] = 32 -- xm1014
CLASS_CONFIG["counterterrorist"].MAX_AMMO["xbowbolt"] = 30 -- scout
CLASS_CONFIG["counterterrorist"].MAX_AMMO["grenade"] = 3 -- he grenade
CLASS_CONFIG["counterterrorist"].MAX_AMMO["ar2altfire"] = 200 -- m249
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO = {}
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["pistol"] = 12 -- usp
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["357"] = 7 -- deagle
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["smg1"] = 50 -- p90
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["ar2"] = 30 -- m4a1
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["buckshot"] = 7 -- xm1014
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["xbowbolt"] = 5 -- scout
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["grenade"] = 1 -- he grenade
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["ar2altfire"] = 50 -- m249
CLASS_CONFIG["counterterrorist"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["scout"] = {}
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_bat"
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_pistol_scout"
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_pistol_scout"
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_scattergun"
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_scattergun"
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_scattergun"
CLASS_CONFIG["scout"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_scattergun"
CLASS_CONFIG["scout"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["scout"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["scout"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["scout"].MAX_AMMO = {}
CLASS_CONFIG["scout"].MAX_AMMO["pistol"] = 100 -- pistol
CLASS_CONFIG["scout"].MAX_AMMO["smg1"] = 64 -- scattergun
CLASS_CONFIG["scout"].PICKUP_AMMO = {}
CLASS_CONFIG["scout"].PICKUP_AMMO["pistol"] = 12 -- pistol
CLASS_CONFIG["scout"].PICKUP_AMMO["smg1"] = 6 -- scattergun
CLASS_CONFIG["scout"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["soldier"] = {}
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_shovel"
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_shotgun_soldier"
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_shotgun_soldier"
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_rocketlauncher"
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_rocketlauncher"
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_rocketlauncher"
CLASS_CONFIG["soldier"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_rocketlauncher"
CLASS_CONFIG["soldier"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["soldier"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["soldier"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["soldier"].MAX_AMMO = {}
CLASS_CONFIG["soldier"].MAX_AMMO["pistol"] = 32 -- shotgun
CLASS_CONFIG["soldier"].MAX_AMMO["smg1"] = 24 -- rocket launcher
CLASS_CONFIG["soldier"].PICKUP_AMMO = {}
CLASS_CONFIG["soldier"].PICKUP_AMMO["pistol"] = 6 -- shotgun
CLASS_CONFIG["soldier"].PICKUP_AMMO["smg1"] = 4 -- rocket launcher
CLASS_CONFIG["soldier"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["pyro"] = {}
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_fireaxe"
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_shotgun_pyro"
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_shotgun_pyro"
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_flamethrower"
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_flamethrower"
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_flamethrower"
CLASS_CONFIG["pyro"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_flamethrower"
CLASS_CONFIG["pyro"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["pyro"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["pyro"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["pyro"].MAX_AMMO = {}
CLASS_CONFIG["pyro"].MAX_AMMO["pistol"] = 32 -- shotgun
CLASS_CONFIG["pyro"].MAX_AMMO["smg1"] = 200 -- flamethrower
CLASS_CONFIG["pyro"].PICKUP_AMMO = {}
CLASS_CONFIG["pyro"].PICKUP_AMMO["pistol"] = 6 -- shotgun
CLASS_CONFIG["pyro"].PICKUP_AMMO["smg1"] = 50 -- flamethrower
CLASS_CONFIG["pyro"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["demoman"] = {}
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_bottle"
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_grenadelauncher"
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_grenadelauncher"
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_pipebomblauncher"
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_pipebomblauncher"
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_pipebomblauncher"
CLASS_CONFIG["demoman"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_pipebomblauncher"
CLASS_CONFIG["demoman"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["demoman"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["demoman"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["demoman"].MAX_AMMO = {}
CLASS_CONFIG["demoman"].MAX_AMMO["pistol"] = 32 -- sticky launcher
CLASS_CONFIG["demoman"].MAX_AMMO["smg1"] = 20 -- pipe launcher
CLASS_CONFIG["demoman"].PICKUP_AMMO = {}
CLASS_CONFIG["demoman"].PICKUP_AMMO["pistol"] = 4 -- sticky launcher
CLASS_CONFIG["demoman"].PICKUP_AMMO["smg1"] = 4 -- pipe launcher
CLASS_CONFIG["demoman"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["heavy"] = {}
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_fists"
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_shotgun_hwg"
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_shotgun_hwg"
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_minigun"
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_minigun"
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_minigun"
CLASS_CONFIG["heavy"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_minigun"
CLASS_CONFIG["heavy"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["heavy"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["heavy"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["heavy"].MAX_AMMO = {}
CLASS_CONFIG["heavy"].MAX_AMMO["pistol"] = 32 -- shotgun
CLASS_CONFIG["heavy"].MAX_AMMO["smg1"] = 200 -- minigun
CLASS_CONFIG["heavy"].PICKUP_AMMO = {}
CLASS_CONFIG["heavy"].PICKUP_AMMO["pistol"] = 6 -- shotgun
CLASS_CONFIG["heavy"].PICKUP_AMMO["smg1"] = 50 -- minigun
CLASS_CONFIG["heavy"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["engineer"] = {}
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_wrench"
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_pistol"
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_pistol"
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_shotgun_primary"
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_shotgun_primary"
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_pda"
CLASS_CONFIG["engineer"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_pda"
CLASS_CONFIG["engineer"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["engineer"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["engineer"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["engineer"].MAX_AMMO = {}
CLASS_CONFIG["engineer"].MAX_AMMO["pistol"] = 200 -- pistol
CLASS_CONFIG["engineer"].MAX_AMMO["smg1"] = 64 -- shotgun
CLASS_CONFIG["engineer"].PICKUP_AMMO = {}
CLASS_CONFIG["engineer"].PICKUP_AMMO["pistol"] = 24 -- pistol
CLASS_CONFIG["engineer"].PICKUP_AMMO["smg1"] = 12 -- shotgun
CLASS_CONFIG["engineer"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["medic"] = {}
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_bonesaw"
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_medigun"
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_medigun"
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_syringegun_medic"
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_syringegun_medic"
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_syringegun_medic"
CLASS_CONFIG["medic"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_syringegun_medic"
CLASS_CONFIG["medic"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["medic"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["medic"].MAX_AMMO = {}
CLASS_CONFIG["medic"].MAX_AMMO["smg1"] = 150 -- syringe gun
CLASS_CONFIG["medic"].PICKUP_AMMO = {}
CLASS_CONFIG["medic"].PICKUP_AMMO["smg1"] = 40 -- syringe gun
CLASS_CONFIG["medic"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["sniper"] = {}
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_club"
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_smg"
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_smg"
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_smg1"] = "tf_weapon_sniperrifle"
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_ar2"] = "tf_weapon_sniperrifle"
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "tf_weapon_sniperrifle"
CLASS_CONFIG["sniper"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "tf_weapon_sniperrifle"
CLASS_CONFIG["sniper"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["sniper"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["sniper"].REPLACEMENT_AMMO["ar2"] = "smg1"
CLASS_CONFIG["sniper"].MAX_AMMO = {}
CLASS_CONFIG["sniper"].MAX_AMMO["pistol"] = 150 -- smg
CLASS_CONFIG["sniper"].MAX_AMMO["smg1"] = 50 -- sniper rifle
CLASS_CONFIG["sniper"].PICKUP_AMMO = {}
CLASS_CONFIG["sniper"].PICKUP_AMMO["pistol"] = 25 -- smg
CLASS_CONFIG["sniper"].PICKUP_AMMO["smg1"] = 5 -- sniper rifle
CLASS_CONFIG["sniper"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["spy"] = {}
CLASS_CONFIG["spy"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["spy"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "tf_weapon_knife"
CLASS_CONFIG["spy"].REPLACEMENT_WEAPONS["weapon_pistol"] = "tf_weapon_revolver"
CLASS_CONFIG["spy"].REPLACEMENT_WEAPONS["weapon_357"] = "tf_weapon_revolver"
CLASS_CONFIG["spy"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["spy"].REPLACEMENT_AMMO["357"] = "pistol"
CLASS_CONFIG["spy"].MAX_AMMO = {}
CLASS_CONFIG["spy"].MAX_AMMO["pistol"] = 36 -- revolver
CLASS_CONFIG["spy"].PICKUP_AMMO = {}
CLASS_CONFIG["spy"].PICKUP_AMMO["pistol"] = 6 -- revolver
CLASS_CONFIG["spy"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["hl1_gordon"] = {}
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_hl1_crowbar"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_hl1_glock"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_hl1_357"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_hl1_mp5"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_hl1_gauss"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_hl1_shotgun"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_hl1_crossbow"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_rpg"] = "weapon_hl1_rpg"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_hl1_handgrenade"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_hl1_tripmine"
CLASS_CONFIG["hl1_gordon"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["hl1_gordon"].MAX_AMMO = {}
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["pistol"] = 250 -- glock
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["357"] = 36 -- 357
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["smg1"] = 250 -- mp5
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["smg1_grenade"] = 3 -- mp5
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["ar2"] = 100 -- gauss
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["buckshot"] = 32 -- shotgun
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["xbowbolt"] = 25 -- crossbow
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["grenade"] = 5 -- hand grenade
CLASS_CONFIG["hl1_gordon"].MAX_AMMO["slam"] = 5 -- tripmine
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO = {}
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["pistol"] = 36 -- glock
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["357"] = 6 -- 357
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["smg1"] = 50 -- mp5
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["smg1_grenade"] = 1 -- mp5
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["ar2"] = 25 -- gauss
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["buckshot"] = 16 -- shotgun
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["xbowbolt"] = 5 -- crossbow
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["grenade"] = 1 -- hand grenade
CLASS_CONFIG["hl1_gordon"].PICKUP_AMMO["slam"] = 1 -- tripmine

CLASS_CONFIG["hl1_scientist"] = {}
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_hl1_crowbar"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_hl1_glock"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_hl1_357"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_hl1_mp5"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_hl1_egon"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_hl1_shotgun"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_hl1_crossbow"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_rpg"] = "weapon_hl1_rpg"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_hl1_snark"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_hl1_tripmine"
CLASS_CONFIG["hl1_scientist"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["hl1_scientist"].MAX_AMMO = {}
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["pistol"] = 250 -- glock
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["357"] = 36 -- 357
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["smg1"] = 250 -- mp5
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["smg1_grenade"] = 3 -- mp5
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["ar2"] = 100 -- egon
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["buckshot"] = 32 -- shotgun
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["xbowbolt"] = 25 -- crossbow
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["grenade"] = 10 -- snark
CLASS_CONFIG["hl1_scientist"].MAX_AMMO["slam"] = 5 -- tripmine
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO = {}
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["pistol"] = 36 -- glock
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["357"] = 6 -- 357
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["smg1"] = 50 -- mp5
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["smg1_grenade"] = 1 -- mp5
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["ar2"] = 25 -- egon
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["buckshot"] = 16 -- shotgun
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["xbowbolt"] = 5 -- crossbow
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["grenade"] = 1 -- snark
CLASS_CONFIG["hl1_scientist"].PICKUP_AMMO["slam"] = 1 -- tripmine

CLASS_CONFIG["hl1_barney"] = {}
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_hl1_crowbar"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_hl1_glock"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_hl1_357"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_hl1_mp5"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_hl1_hornetgun"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_hl1_shotgun"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_hl1_crossbow"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_rpg"] = "weapon_hl1_rpg"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_hl1_satchel"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_hl1_tripmine"
CLASS_CONFIG["hl1_barney"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["hl1_barney"].MAX_AMMO = {}
CLASS_CONFIG["hl1_barney"].MAX_AMMO["pistol"] = 250 -- glock
CLASS_CONFIG["hl1_barney"].MAX_AMMO["357"] = 36 -- 357
CLASS_CONFIG["hl1_barney"].MAX_AMMO["smg1"] = 250 -- mp5
CLASS_CONFIG["hl1_barney"].MAX_AMMO["smg1_grenade"] = 3 -- mp5
CLASS_CONFIG["hl1_barney"].MAX_AMMO["ar2"] = 16 -- hornet gun
CLASS_CONFIG["hl1_barney"].MAX_AMMO["buckshot"] = 32 -- shotgun
CLASS_CONFIG["hl1_barney"].MAX_AMMO["xbowbolt"] = 25 -- crossbow
CLASS_CONFIG["hl1_barney"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["hl1_barney"].MAX_AMMO["grenade"] = 5 -- satchel
CLASS_CONFIG["hl1_barney"].MAX_AMMO["slam"] = 5 -- tripmine
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO = {}
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["pistol"] = 36 -- glock
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["357"] = 6 -- 357
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["smg1"] = 50 -- mp5
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["smg1_grenade"] = 1 -- mp5
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["ar2"] = 4 -- hornet gun
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["buckshot"] = 16 -- shotgun
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["xbowbolt"] = 5 -- crossbow
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["grenade"] = 1 -- satchel
CLASS_CONFIG["hl1_barney"].PICKUP_AMMO["slam"] = 1 -- tripmine

CLASS_CONFIG["quake3"] = {}
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_q3_gauntlet"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_q3_machinegun"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_q3_shotgun"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_q3_rocketlauncher"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_q3_grenadelauncher"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_q3_plasmagun"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_q3_railgun"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_q3_lightninggun"
CLASS_CONFIG["quake3"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_q3_bfg10k"
CLASS_CONFIG["quake3"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["quake3"].MAX_AMMO = {}
CLASS_CONFIG["quake3"].MAX_AMMO["pistol"] = 200 -- machine gun
CLASS_CONFIG["quake3"].MAX_AMMO["357"] = 25 -- shotgun
CLASS_CONFIG["quake3"].MAX_AMMO["smg1"] = 25 -- rocket launcher
CLASS_CONFIG["quake3"].MAX_AMMO["ar2"] = 25 -- grenade launcher
CLASS_CONFIG["quake3"].MAX_AMMO["buckshot"] = 200 -- plasma gun
CLASS_CONFIG["quake3"].MAX_AMMO["xbowbolt"] = 25 -- rail gun
CLASS_CONFIG["quake3"].MAX_AMMO["grenade"] = 200 -- lightning gun
CLASS_CONFIG["quake3"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["quake3"].MAX_AMMO["slam"] = 25 -- bfg
CLASS_CONFIG["quake3"].MAX_AMMO["ar2altfire"] = 25 -- bfg
CLASS_CONFIG["quake3"].PICKUP_AMMO = {}
CLASS_CONFIG["quake3"].PICKUP_AMMO["pistol"] = 25 -- machine gun
CLASS_CONFIG["quake3"].PICKUP_AMMO["357"] = 5 -- shotgun
CLASS_CONFIG["quake3"].PICKUP_AMMO["smg1"] = 5 -- rocket launcher
CLASS_CONFIG["quake3"].PICKUP_AMMO["ar2"] = 5 -- grenade launcher
CLASS_CONFIG["quake3"].PICKUP_AMMO["buckshot"] = 25 -- plasma gun
CLASS_CONFIG["quake3"].PICKUP_AMMO["xbowbolt"] = 5 -- rail gun
CLASS_CONFIG["quake3"].PICKUP_AMMO["grenade"] = 25 -- lightning gun
CLASS_CONFIG["quake3"].PICKUP_AMMO["slam"] = 5 -- bfg
CLASS_CONFIG["quake3"].PICKUP_AMMO["ar2altfire"] = 5 -- bfg
CLASS_CONFIG["quake3"].PICKUP_AMMO["rpg_round"] = 1 -- rpg

CLASS_CONFIG["h3_masterchief"] = {}
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "halo3_sword"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "halo3_hammer"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_pistol"] = "halo3_magnum"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_357"] = "halo3_bruteshot"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_smg1"] = "halo3_assaultrifle"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_ar2"] = "halo3_battlerifle"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "halo3_shotgun"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "halo3_sniper"
--CLASS_CONFIG["h3_masterchief"].REPLACEMENT_WEAPONS["weapon_slam"] = "halo3_rocketlauncher"
CLASS_CONFIG["h3_masterchief"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["h3_masterchief"].MAX_AMMO = {}
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["pistol"] = 48 -- magnum
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["357"] = 18 -- bruteshot
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["smg1"] = 384 -- assault rifle
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["ar2"] = 144 -- battle rifle
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["buckshot"] = 24 -- shotgun
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["xbowbolt"] = 24 -- sniper
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["h3_masterchief"].MAX_AMMO["slam"] = 5 -- slam
--CLASS_CONFIG["h3_masterchief"].MAX_AMMO["ar2altfire"] = 10 -- rocket launcher
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO = {}
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["pistol"] = 16 -- magnum
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["357"] = 6 -- bruteshot
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["smg1"] = 32 -- assault rifle
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["ar2"] = 36 -- battle rifle
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["buckshot"] = 6 -- shotgun
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["xbowbolt"] = 4 -- sniper
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["slam"] = 1 -- slam
--CLASS_CONFIG["h3_masterchief"].PICKUP_AMMO["ar2altfire"] = 1 -- rocket launcher

CLASS_CONFIG["h3_arbiter"] = {}
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "halo3_sword"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "halo3_hammer"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_pistol"] = "halo3_plasmapistol"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_357"] = "halo3_sntbeam"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_smg1"] = "halo3_plasmarifle"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_ar2"] = "halo3_carbine"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "halo3_needler"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "halo3_beamrifle"
--CLASS_CONFIG["h3_arbiter"].REPLACEMENT_WEAPONS["weapon_slam"] = "halo3_fuelrodcannon"
CLASS_CONFIG["h3_arbiter"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["h3_arbiter"].MAX_AMMO = {}
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["pistol"] = 100 -- plasma pistol
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["357"] = 100 -- sentinel beam
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["smg1"] = 100 -- plasma rifle
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["ar2"] = 126 -- carbine
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["buckshot"] = 76 -- needler
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["xbowbolt"] = 100 -- beam rifle
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["h3_arbiter"].MAX_AMMO["slam"] = 5 -- slam
--CLASS_CONFIG["h3_arbiter"].MAX_AMMO["ar2altfire"] = 10 -- fuel rod cannon
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO = {}
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["pistol"] = 20 -- plasma pistol
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["357"] = 20 -- sentinel beam
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["smg1"] = 20 -- plasma rifle
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["ar2"] = 36 -- carbine
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["buckshot"] = 38 -- needler
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["xbowbolt"] = 20 -- beam rifle
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["slam"] = 1 -- slam
--CLASS_CONFIG["h3_arbiter"].PICKUP_AMMO["ar2altfire"] = 1 -- fuel rod cannon
CLASS_CONFIG["h3_arbiter"].ENERGY_WEAPON = {}
CLASS_CONFIG["h3_arbiter"].ENERGY_WEAPON["pistol"] = "halo3_plasmapistol"
CLASS_CONFIG["h3_arbiter"].ENERGY_WEAPON["357"] = "halo3_sntbeam"
CLASS_CONFIG["h3_arbiter"].ENERGY_WEAPON["smg1"] = "halo3_plasmarifle"
CLASS_CONFIG["h3_arbiter"].ENERGY_WEAPON["xbowbolt"] = "halo3_beamrifle"

CLASS_CONFIG["l4d_bill"] = {}
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_l4d2_machete"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "weapon_l4d2_chainsaw"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_l4d2_pistol"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_l4d2_pistol_magnum"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_l4d2_smg"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_l4d2_rifle"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_l4d2_pumpshotgun"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_l4d2_sniper_military"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_l4d2_rifle_m60"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_WEAPONS["weapon_medkit"] = "weapon_l4d2_first_aid_kit"
CLASS_CONFIG["l4d_bill"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["l4d_bill"].MAX_AMMO = {}
CLASS_CONFIG["l4d_bill"].MAX_AMMO["pistol"] = 15 -- pistol
CLASS_CONFIG["l4d_bill"].MAX_AMMO["357"] = 8 -- deagle
CLASS_CONFIG["l4d_bill"].MAX_AMMO["smg1"] = 250 -- smg
CLASS_CONFIG["l4d_bill"].MAX_AMMO["ar2"] = 150 -- rifle
CLASS_CONFIG["l4d_bill"].MAX_AMMO["buckshot"] = 40 -- shotgun
CLASS_CONFIG["l4d_bill"].MAX_AMMO["xbowbolt"] = 60 -- sniper
CLASS_CONFIG["l4d_bill"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["l4d_bill"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["l4d_bill"].MAX_AMMO["slam"] = 150 -- m60
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO = {}
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["pistol"] = 0 -- pistol
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["357"] = 0 -- deagle
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["smg1"] = 50 -- smg
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["ar2"] = 30 -- rifle
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["buckshot"] = 8 -- shotgun
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["xbowbolt"] = 5 -- sniper
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["l4d_bill"].PICKUP_AMMO["slam"] = 1 -- m60

CLASS_CONFIG["l4d_francis"] = {}
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_l4d2_baseball_bat"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "weapon_l4d2_chainsaw"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_l4d2_pistol"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_l4d2_pistol_magnum"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_l4d2_smg"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_l4d2_rifle_ak47"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_l4d2_shotgun_chrome"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_l4d2_sniper_military"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_l4d2_rifle_m60"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_WEAPONS["weapon_medkit"] = "weapon_l4d2_first_aid_kit"
CLASS_CONFIG["l4d_francis"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["l4d_francis"].MAX_AMMO = {}
CLASS_CONFIG["l4d_francis"].MAX_AMMO["pistol"] = 15 -- pistol
CLASS_CONFIG["l4d_francis"].MAX_AMMO["357"] = 8 -- deagle
CLASS_CONFIG["l4d_francis"].MAX_AMMO["smg1"] = 250 -- smg
CLASS_CONFIG["l4d_francis"].MAX_AMMO["ar2"] = 150 -- rifle
CLASS_CONFIG["l4d_francis"].MAX_AMMO["buckshot"] = 40 -- shotgun
CLASS_CONFIG["l4d_francis"].MAX_AMMO["xbowbolt"] = 60 -- sniper
CLASS_CONFIG["l4d_francis"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["l4d_francis"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["l4d_francis"].MAX_AMMO["slam"] = 150 -- m60
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO = {}
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["pistol"] = 0 -- pistol
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["357"] = 0 -- deagle
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["smg1"] = 50 -- smg
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["ar2"] = 30 -- rifle
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["buckshot"] = 8 -- shotgun
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["xbowbolt"] = 5 -- sniper
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["grenade"] = 1 -- grenade"weapon_l4d2_
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["l4d_francis"].PICKUP_AMMO["slam"] = 1 -- m60

CLASS_CONFIG["l4d_louis"] = {}
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_l4d2_electric_guitar"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "weapon_l4d2_chainsaw"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_l4d2_pistol"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_l4d2_pistol_magnum"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_l4d2_smg_silenced"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_l4d2_rifle_desert"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_l4d2_shotgun_spas"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_l4d2_sniper_military"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_l4d2_rifle_m60"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_WEAPONS["weapon_medkit"] = "weapon_l4d2_first_aid_kit"
CLASS_CONFIG["l4d_louis"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["l4d_louis"].MAX_AMMO = {}
CLASS_CONFIG["l4d_louis"].MAX_AMMO["pistol"] = 15 -- pistol
CLASS_CONFIG["l4d_louis"].MAX_AMMO["357"] = 8 -- deagle
CLASS_CONFIG["l4d_louis"].MAX_AMMO["smg1"] = 250 -- smg
CLASS_CONFIG["l4d_louis"].MAX_AMMO["ar2"] = 150 -- rifle
CLASS_CONFIG["l4d_louis"].MAX_AMMO["buckshot"] = 40 -- shotgun
CLASS_CONFIG["l4d_louis"].MAX_AMMO["xbowbolt"] = 60 -- sniper
CLASS_CONFIG["l4d_louis"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["l4d_louis"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["l4d_louis"].MAX_AMMO["slam"] = 150 -- m60
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO = {}
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["pistol"] = 0 -- pistol
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["357"] = 0 -- deagle
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["smg1"] = 50 -- smg
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["ar2"] = 30 -- rifle
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["buckshot"] = 10 -- shotgun
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["xbowbolt"] = 5 -- sniper
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["l4d_louis"].PICKUP_AMMO["slam"] = 1 -- m60

CLASS_CONFIG["l4d_zoey"] = {}
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_l4d2_katana"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "weapon_l4d2_chainsaw"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_l4d2_pistol"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_l4d2_pistol_magnum"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_l4d2_smg_silenced"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_l4d2_rifle_sg552"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_l4d2_autoshotgun"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_l4d2_sniper_military"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_l4d2_rifle_m60"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_WEAPONS["weapon_medkit"] = "weapon_l4d2_first_aid_kit"
CLASS_CONFIG["l4d_zoey"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["l4d_zoey"].MAX_AMMO = {}
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["pistol"] = 15 -- pistol
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["357"] = 8 -- deagle
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["smg1"] = 250 -- smg
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["ar2"] = 150 -- rifle
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["buckshot"] = 40 -- shotgun
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["xbowbolt"] = 60 -- sniper
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["l4d_zoey"].MAX_AMMO["slam"] = 150 -- m60
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO = {}
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["pistol"] = 0 -- pistol
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["357"] = 0 -- deagle
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["smg1"] = 50 -- smg
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["ar2"] = 30 -- rifle
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["buckshot"] = 10 -- shotgun
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["xbowbolt"] = 5 -- sniper
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["l4d_zoey"].PICKUP_AMMO["slam"] = 1 -- m60

CLASS_CONFIG["mp_samus"] = {}
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_stunstick"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_mp_powersuit"
CLASS_CONFIG["mp_samus"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["mp_samus"].MAX_AMMO = {}
CLASS_CONFIG["mp_samus"].MAX_AMMO["pistol"] = 0
CLASS_CONFIG["mp_samus"].MAX_AMMO["357"] = 0
CLASS_CONFIG["mp_samus"].MAX_AMMO["smg1"] = 0
CLASS_CONFIG["mp_samus"].MAX_AMMO["ar2"] = 0
CLASS_CONFIG["mp_samus"].MAX_AMMO["buckshot"] = 0
CLASS_CONFIG["mp_samus"].MAX_AMMO["xbowbolt"] = 0
CLASS_CONFIG["mp_samus"].MAX_AMMO["grenade"] = 5
CLASS_CONFIG["mp_samus"].MAX_AMMO["rpg_round"] = 5
CLASS_CONFIG["mp_samus"].MAX_AMMO["slam"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO = {}
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["pistol"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["357"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["smg1"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["ar2"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["buckshot"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["xbowbolt"] = 0
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["grenade"] = 1
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["rpg_round"] = 1
CLASS_CONFIG["mp_samus"].PICKUP_AMMO["slam"] = 0
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON = {}
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_crowbar"] = 1 -- Power beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_stunstick"] = 1 -- Power beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_pistol"] = 1 -- Power beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_357"] = 1 -- Power beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_smg1"] = 1 -- Power beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_ar2"] = 2 -- Wave beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_shotgun"] = 3 -- Ice beam
CLASS_CONFIG["mp_samus"].POWERSUIT_WEAPON["weapon_crossbow"] = 4 -- Plasma beam

CLASS_CONFIG["dystopia_corp"] = {}
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_dystopia_fist"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_dystopia_heavymachpistol"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_dystopia_smartlocks"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_dystopia_assault"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_dystopia_tesla"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_dystopia_basilisk"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_dystopia_ion"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_dystopia_minigun"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_dystopia_spidergrenade"
CLASS_CONFIG["dystopia_corp"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["dystopia_corp"].MAX_AMMO = {}
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["pistol"] = 96 -- pistol
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["357"] = 192 -- smartlock pistols
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["smg1"] = 160 -- assault rifle
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["ar2"] = 120 -- tesla gun
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["buckshot"] = 60 -- basilisk
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["xbowbolt"] = 16 -- ion cannon
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["slam"] = 300 -- minigun
CLASS_CONFIG["dystopia_corp"].MAX_AMMO["ar2altfire"] = 300 -- minigun
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO = {}
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["pistol"] = 24 -- pistol
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["357"] = 48 -- smartlock pistols
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["smg1"] = 40 -- assault rifle
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["ar2"] = 30 -- tesla gun
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["buckshot"] = 15 -- basilisk
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["xbowbolt"] = 4 -- ion cannon
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["dystopia_corp"].PICKUP_AMMO["ar2altfire"] = 100 -- minigun

CLASS_CONFIG["dystopia_punk"] = {}
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS = {}
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_crowbar"] = "weapon_dystopia_katana"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_pistol"] = "weapon_dystopia_machpistol"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_357"] = "weapon_dystopia_smartlocks"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_smg1"] = "weapon_dystopia_assault"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_ar2"] = "weapon_dystopia_grenlauncher"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_shotgun"] = "weapon_dystopia_shotgun"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_crossbow"] = "weapon_dystopia_mk808"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_slam"] = "weapon_dystopia_minigun"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_WEAPONS["weapon_frag"] = "weapon_dystopia_grenade"
CLASS_CONFIG["dystopia_punk"].REPLACEMENT_AMMO = {}
CLASS_CONFIG["dystopia_punk"].MAX_AMMO = {}
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["pistol"] = 96 -- pistol
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["357"] = 192 -- smartlock pistols
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["smg1"] = 160 -- assault rifle
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["ar2"] = 20 -- grenade launcher
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["buckshot"] = 30 -- shotgun
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["xbowbolt"] = 30 -- mk808
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["grenade"] = 5 -- grenade
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["rpg_round"] = 5 -- rpg
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["slam"] = 300 -- minigun
CLASS_CONFIG["dystopia_punk"].MAX_AMMO["ar2altfire"] = 300 -- minigun
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO = {}
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["pistol"] = 24 -- pistol
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["357"] = 48 -- smartlock pistols
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["smg1"] = 40 -- assault rifle
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["ar2"] = 4 -- grenade launcher
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["buckshot"] = 6 -- shotgun
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["xbowbolt"] = 8 -- mk808
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["grenade"] = 1 -- grenade
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["rpg_round"] = 1 -- rpg
CLASS_CONFIG["dystopia_punk"].PICKUP_AMMO["ar2altfire"] = 100 -- minigun

local IS_CUSTOM_WEAPON = {}

for k1,v1 in pairs(CLASS_CONFIG) do
	for k2,v2 in pairs(v1.REPLACEMENT_WEAPONS) do
		IS_CUSTOM_WEAPON[v2] = true
	end
end

local WEP_TO_AMMO = {}

WEP_TO_AMMO["weapon_357"] = "357"
WEP_TO_AMMO["weapon_ar2"] = "ar2"
WEP_TO_AMMO["weapon_crossbow"] = "xbowbolt"
WEP_TO_AMMO["weapon_pistol"] = "pistol"
WEP_TO_AMMO["weapon_rpg"] = "rpg_round"
WEP_TO_AMMO["weapon_shotgun"] = "buckshot"
WEP_TO_AMMO["weapon_smg1"] = "smg1"
WEP_TO_AMMO["weapon_frag"] = "grenade"
WEP_TO_AMMO["weapon_slam"] = "slam"

WEP_TO_AMMO["weapon_ak47"] = "ar2"
WEP_TO_AMMO["weapon_ak47_admin"] = "ar2"
WEP_TO_AMMO["weapon_aug"] = "ar2"
WEP_TO_AMMO["weapon_awp"] = "xbowbolt"
WEP_TO_AMMO["weapon_c4"] = "slam"
WEP_TO_AMMO["weapon_deagle"] = "357"
WEP_TO_AMMO["weapon_elite"] = "357"
WEP_TO_AMMO["weapon_famas"] = "smg1"
WEP_TO_AMMO["weapon_fiveseven"] = "357"
WEP_TO_AMMO["weapon_flashbang"] = "grenade"
WEP_TO_AMMO["weapon_g3sg1"] = "ar2"
WEP_TO_AMMO["weapon_galil"] = "smg1"
WEP_TO_AMMO["weapon_glock"] = "pistol"
WEP_TO_AMMO["weapon_hegrenade"] = "grenade"
WEP_TO_AMMO["weapon_m3"] = "buckshot"
WEP_TO_AMMO["weapon_m4a1"] = "ar2"
WEP_TO_AMMO["weapon_m249"] = "ar2altfire"
WEP_TO_AMMO["weapon_mac10"] = "smg1"
WEP_TO_AMMO["weapon_mp5navy"] = "smg1"
WEP_TO_AMMO["weapon_p90"] = "smg1"
WEP_TO_AMMO["weapon_p228"] = "pistol"
WEP_TO_AMMO["weapon_scout"] = "xbowbolt"
WEP_TO_AMMO["weapon_sg550"] = "ar2"
WEP_TO_AMMO["weapon_sg552"] = "ar2"
WEP_TO_AMMO["weapon_smokegrenade"] = "grenade"
WEP_TO_AMMO["weapon_tmp"] = "smg1"
WEP_TO_AMMO["weapon_ump45"] = "smg1"
WEP_TO_AMMO["weapon_usp"] = "pistol"
WEP_TO_AMMO["weapon_xm1014"] = "buckshot"

WEP_TO_AMMO["tf_weapon_flamethrower"] = "smg1"
WEP_TO_AMMO["tf_weapon_grenadelauncher"] = "pistol"
WEP_TO_AMMO["tf_weapon_minigun"] = "smg1"
WEP_TO_AMMO["tf_weapon_pipebomblauncher"] = "smg1"
WEP_TO_AMMO["tf_weapon_pistol"] = "pistol"
WEP_TO_AMMO["tf_weapon_pistol_scout"] = "pistol"
WEP_TO_AMMO["tf_weapon_revolver"] = "pistol"
WEP_TO_AMMO["tf_weapon_rocketlauncher"] = "smg1"
WEP_TO_AMMO["tf_weapon_scattergun"] = "smg1"
WEP_TO_AMMO["tf_weapon_shotgun_hwg"] = "pistol"
WEP_TO_AMMO["tf_weapon_shotgun_primary"] = "pistol"
WEP_TO_AMMO["tf_weapon_shotgun_pyro"] = "pistol"
WEP_TO_AMMO["tf_weapon_shotgun_soldier"] = "pistol"
WEP_TO_AMMO["tf_weapon_smg"] = "pistol"
WEP_TO_AMMO["tf_weapon_sniperrifle"] = "smg1"
WEP_TO_AMMO["tf_weapon_syringegun_medic"] = "smg1"

WEP_TO_AMMO["weapon_hl1_glock"] = "pistol"
WEP_TO_AMMO["weapon_hl1_357"] = "357"
WEP_TO_AMMO["weapon_hl1_mp5"] = "smg1"
WEP_TO_AMMO["weapon_hl1_egon"] = "ar2"
WEP_TO_AMMO["weapon_hl1_gauss"] = "ar2"
WEP_TO_AMMO["weapon_hl1_hornetgun"] = "ar2"
WEP_TO_AMMO["weapon_hl1_shotgun"] = "buckshot"
WEP_TO_AMMO["weapon_hl1_crossbow"] = "xbowbolt"
WEP_TO_AMMO["weapon_hl1_rpg"] = "rpg_round"
WEP_TO_AMMO["weapon_hl1_handgrenade"] = "grenade"
WEP_TO_AMMO["weapon_hl1_satchel"] = "grenade"
WEP_TO_AMMO["weapon_hl1_snark"] = "grenade"
WEP_TO_AMMO["weapon_hl1_tripmine"] = "slam"

WEP_TO_AMMO["weapon_q3_machinegun"] = "pistol"
WEP_TO_AMMO["weapon_q3_chaingun"] = "pistol"
WEP_TO_AMMO["weapon_q3_shotgun"] = "357"
WEP_TO_AMMO["weapon_q3_rocketlauncher"] = "smg1"
WEP_TO_AMMO["weapon_q3_grenadelauncher"] = "ar2"
WEP_TO_AMMO["weapon_q3_plasmagun"] = "buckshot"
WEP_TO_AMMO["weapon_q3_railgun"] = "xbowbolt"
WEP_TO_AMMO["weapon_q3_lightninggun"] = "grenade"
WEP_TO_AMMO["weapon_q3_bfg10k"] = "ar2altfire"

WEP_TO_AMMO["halo3_magnum"] = "pistol"
WEP_TO_AMMO["halo3_bruteshot"] = "357"
WEP_TO_AMMO["halo3_smg"] = "smg1"
WEP_TO_AMMO["halo3_assaultrifle"] = "smg1"
WEP_TO_AMMO["halo3_battlerifle"] = "ar2"
WEP_TO_AMMO["halo3_shotgun"] = "buckshot"
WEP_TO_AMMO["halo3_sniper"] = "xbowbolt"
--WEP_TO_AMMO["halo3_rocketlauncher"] = "ar2altfire"
WEP_TO_AMMO["halo3_plasmapistol"] = "pistol"
WEP_TO_AMMO["halo3_sntbeam"] = "357"
WEP_TO_AMMO["halo3_plasmarifle"] = "smg1"
WEP_TO_AMMO["halo3_carbine"] = "ar2"
WEP_TO_AMMO["halo3_needler"] = "buckshot"
WEP_TO_AMMO["halo3_beamrifle"] = "xbowbolt"
--WEP_TO_AMMO["halo3_fuelrodcannon"] = "ar2altfire"

WEP_TO_AMMO["weapon_l4d2_pistol"] = "pistol"
WEP_TO_AMMO["weapon_l4d2_pistol_magnum"] = "357"
WEP_TO_AMMO["weapon_l4d2_smg"] = "smg1"
WEP_TO_AMMO["weapon_l4d2_smg_silenced"] = "smg1"
WEP_TO_AMMO["weapon_l4d2_rifle"] = "ar2"
WEP_TO_AMMO["weapon_l4d2_rifle_ak47"] = "ar2"
WEP_TO_AMMO["weapon_l4d2_rifle_desert"] = "ar2"
WEP_TO_AMMO["weapon_l4d2_rifle_m60"] = "ar2altfire"
WEP_TO_AMMO["weapon_l4d2_rifle_sg552"] = "ar2"
WEP_TO_AMMO["weapon_l4d2_pumpshotgun"] = "buckshot"
WEP_TO_AMMO["weapon_l4d2_shotgun_chrome"] = "buckshot"
WEP_TO_AMMO["weapon_l4d2_shotgun_spas"] = "buckshot"
WEP_TO_AMMO["weapon_l4d2_autoshotgun"] = "buckshot"
WEP_TO_AMMO["weapon_l4d2_sniper_military"] = "xbowbolt"

WEP_TO_AMMO["weapon_dystopia_machpistol"] = "pistol"
WEP_TO_AMMO["weapon_dystopia_heavymachpistol"] = "pistol"
WEP_TO_AMMO["weapon_dystopia_smartlocks"] = "357"
WEP_TO_AMMO["weapon_dystopia_assault"] = "smg1"
WEP_TO_AMMO["weapon_dystopia_grenlauncher"] = "ar2"
WEP_TO_AMMO["weapon_dystopia_tesla"] = "ar2"
WEP_TO_AMMO["weapon_dystopia_shotgun"] = "buckshot"
WEP_TO_AMMO["weapon_dystopia_basilisk"] = "buckshot"
WEP_TO_AMMO["weapon_dystopia_mk808"] = "xbowbolt"
WEP_TO_AMMO["weapon_dystopia_ion"] = "xbowbolt"
WEP_TO_AMMO["weapon_dystopia_minigun"] = "ar2altfire"
WEP_TO_AMMO["weapon_dystopia_grenade"] = "grenade"
WEP_TO_AMMO["weapon_dystopia_spidergrenade"] = "grenade"

local AMMONUM_TO_STRING = {}
AMMONUM_TO_STRING[1] = "ar2"
AMMONUM_TO_STRING[2] = "ar2altfire"
AMMONUM_TO_STRING[3] = "pistol"
AMMONUM_TO_STRING[4] = "smg1"
AMMONUM_TO_STRING[5] = "357"
AMMONUM_TO_STRING[6] = "xbowbolt"
AMMONUM_TO_STRING[7] = "buckshot"
AMMONUM_TO_STRING[8] = "rpg_round"
AMMONUM_TO_STRING[9] = "smg1_grenade"
AMMONUM_TO_STRING[10] = "grenade"
AMMONUM_TO_STRING[11] = "slam"

local WEAPON_RANDOM = {}
WEAPON_RANDOM[1] = "weapon_357"
WEAPON_RANDOM[2] = "weapon_ar2"
WEAPON_RANDOM[3] = "weapon_crossbow"
WEAPON_RANDOM[4] = "weapon_pistol"
WEAPON_RANDOM[5] = "weapon_shotgun"
WEAPON_RANDOM[6] = "weapon_smg1"

local ITEM_RANDOM = {}
ITEM_RANDOM[1] = "item_ammo_357_large"
ITEM_RANDOM[2] = "item_ammo_ar2_large"
ITEM_RANDOM[3] = "item_ammo_crossbow"
ITEM_RANDOM[4] = "item_ammo_pistol_large"
ITEM_RANDOM[5] = "item_ammo_smg1_large"
ITEM_RANDOM[6] = "item_box_buckshot"

local REPLACE_ENTS = {}
REPLACE_ENTS["weapon_mp5k"] = "weapon_smg1"
REPLACE_ENTS["weapon_mg1"] = "weapon_ar2"
REPLACE_ENTS["weapon_sl8"] = "weapon_ar2"
REPLACE_ENTS["weapon_sniperrifle"] = "weapon_crossbow"
REPLACE_ENTS["weapon_uzi"] = "weapon_smg1"
REPLACE_ENTS["weapon_deagle"] = "weapon_357"
REPLACE_ENTS["weapon_healer"] = "weapon_medkit"
REPLACE_ENTS["npc_ichthyosaur"] = "monster_ichthyosaur"
REPLACE_ENTS["npc_gargantua"] = "monster_gargantua"
REPLACE_ENTS["npc_alien_grunt"] = "monster_alien_grunt"
REPLACE_ENTS["npc_hassassin"] = "monster_human_assassin"
REPLACE_ENTS["npc_houndeye"] = "monster_houndeye"
REPLACE_ENTS["npc_bullsquid"] = "monster_bullchicken"
REPLACE_ENTS["npc_hgrunt"] = "monster_human_grunt"
REPLACE_ENTS["npc_defender"] = "npc_hunter"
REPLACE_ENTS["item_box_sl8_rounds"] = "item_ammo_ar2_large"
REPLACE_ENTS["item_box_sniper_rounds"] = "item_ammo_crossbow"
REPLACE_ENTS["item_ammo_tau"] = "item_ammo_smg1_large"
REPLACE_ENTS["weapon_scripted"] = "WEAPON_RANDOM"
REPLACE_ENTS["item_custom"] = "ITEM_RANDOM"
REPLACE_ENTS["weapon_alyxgun"] = "weapon_357"
REPLACE_ENTS["weapon_annabelle"] = "weapon_shotgun"
REPLACE_ENTS["item_box_alyxrounds"] = "item_ammo_357"

local REPLACE_AMMO = {}
REPLACE_AMMO["ammo_357"] = "item_ammo_357"
REPLACE_AMMO["ammo_mp5clip"] = "item_ammo_smg1"
REPLACE_AMMO["ammo_9mmAR"] = "item_ammo_smg1"
REPLACE_AMMO["ammo_ARgrenades"] = "item_ammo_smg1_grenade"
REPLACE_AMMO["ammo_9mmbox"] = "item_ammo_smg1_large"
REPLACE_AMMO["ammo_9mmclip"] = "item_ammo_pistol"
REPLACE_AMMO["ammo_glockclip"] = "item_ammo_pistol"
REPLACE_AMMO["ammo_buckshot"] = "item_box_buckshot"
REPLACE_AMMO["ammo_crossbow"] = "item_ammo_crossbow"
REPLACE_AMMO["ammo_gaussclip"] = "item_ammo_ar2"
REPLACE_AMMO["ammo_rpgclip"] = "item_rpg_round"

local REPLACE_WEAPON = {}
REPLACE_WEAPON["weapon_crowbar_hl1"] = "weapon_crowbar"
REPLACE_WEAPON["weapon_glock_hl1"] = "weapon_pistol"
REPLACE_WEAPON["weapon_357_hl1"] = "weapon_357"
REPLACE_WEAPON["weapon_mp5_hl1"] = "weapon_smg1"
REPLACE_WEAPON["weapon_gauss"] = "weapon_ar2"
REPLACE_WEAPON["weapon_egon"] = "weapon_ar2"
REPLACE_WEAPON["weapon_hornetgun"] = "weapon_ar2"
REPLACE_WEAPON["weapon_shotgun_hl1"] = "weapon_shotgun"
REPLACE_WEAPON["weapon_crossbow_hl1"] = "weapon_crossbow"
REPLACE_WEAPON["weapon_handgrenade"] = "weapon_frag"
REPLACE_WEAPON["weapon_satchel"] = "weapon_frag"
REPLACE_WEAPON["weapon_snark"] = "weapon_frag"
REPLACE_WEAPON["weapon_rpg_hl1"] = "weapon_rpg"
REPLACE_WEAPON["weapon_tripmine"] = "weapon_slam"

local NPC_POINTS = {}
NPC_POINTS["npc_antlion"] = 2
NPC_POINTS["npc_antlionguard"] = 8
NPC_POINTS["npc_barnacle"] = 1
NPC_POINTS["npc_citizen"] = -5
NPC_POINTS["npc_manhack"] = 1
NPC_POINTS["npc_rollermine"] = 2
NPC_POINTS["npc_stalker"] = 2
NPC_POINTS["npc_metropolice"] = 2
NPC_POINTS["npc_combine_s"] = 3
NPC_POINTS["npc_sniper"] = 4
NPC_POINTS["npc_hunter"] = 5
NPC_POINTS["npc_strider"] = 10
NPC_POINTS["npc_combinegunship"] = 12
NPC_POINTS["npc_helicopter"] = 15
NPC_POINTS["npc_headcrab"] = 1
NPC_POINTS["npc_headcrab_black"] = 1
NPC_POINTS["npc_headcrab_fast"] = 1
NPC_POINTS["npc_zombie"] = 2
NPC_POINTS["npc_zombie_torso"] = 1
NPC_POINTS["npc_zombine"] = 3
NPC_POINTS["npc_fastzombie"] = 2
NPC_POINTS["npc_fastzombie_torso"] = 1
NPC_POINTS["npc_poisonzombie"] = 3
NPC_POINTS["npc_ichthyosaur"] = 5
NPC_POINTS["npc_turret_ceiling"] = 5
NPC_POINTS["npc_turret_floor"] = 2
NPC_POINTS["npc_turret_ground"] = 2
NPC_POINTS["npc_vortigaunt"] = 4
NPC_POINTS["monster_gargantua"] = 10
NPC_POINTS["monster_alien_grunt"] = 3
NPC_POINTS["monster_human_assassin"] = 3
NPC_POINTS["monster_houndeye"] = 1
NPC_POINTS["monster_bullchicken"] = 2

for k,_ in pairs(REPLACE_ENTS) do
	if(string.sub(k,1,4) != "npc_" && string.sub(k,1,8) != "monster_" && k != "weapon_medkit") then
		scripted_ents.Register({Type="point"}, k, false)
	end
end

scripted_ents.Register({Type="anim"}, "info_waypoint", false)
scripted_ents.Register({Type="brush", Base="base_brush"}, "trigger_once_oc", false)
scripted_ents.Register({Type="brush", Base="base_brush"}, "trigger_multiple_oc", false)

GM.RefreshOCSpawn = false

local rebelmaps = {
	"js_build_puzzle1_ob",
	"js_build_puzzle2_ob",
	"js_build_puzzle3_ob",
	"js_build_puzzle4_ob",
	"js_build_puzzle5_ob",
	"js_build_puzzle6_ob",
	"js_build_puzzle7_ob",
	"js_build_puzzle8_ob",
	"js_build_puzzle9_ob_r1",
	"js_build_puzzle10_ob_v4",
	"js_build_puzzle_eleven_v7",
	"js_build_puzzle12_ob",
	"js_build_puzzle13_ob",
	"js_build_puzzle14_ob1",
	"js_build_puzzle_fifteen_v5a",
	"js_build_puzzle_sixteen_v5c",
	"js_build_puzzle_seventeen_v5e",
	"js_build_puzzle_eighteen_v2",
	"js_build_puzzle19_ob",
	"poison_puzzle_aztec_v6",
	"poison_puzzle_base_v1",
	"poison_puzzle_christmas_beta2",
	"poison_puzzle_lego_v2",
	"mph_puzzle_one_v4",
	"mph_twilight_v3",
	"dr_puzzle_mario_final",
	"ow_puzzleoflove_one_v10",
	"puzlehl2",
	"coop_port_sg_zb",
	"mph_crane_hop_v4",
	"mph_fire_pit_final_v5",
	"z_harrier_b",
	"z_harrier2_f",
	"coop_citadel_escape_p6",
	"coop_citadel_escape_v2fix",
	"coop_mushroomcaves_v1",
	"mph_citadel_escape_z1_test",
	"js_coop_powerworks_v2",
	"js_coop_monsterkill_reload_b",
	"poison_coop_re1_beta1",
	"tbr_coop_red_keops_v4"
}

local activePlayerCount = 0

CreateConVar('coop_plr_take_dmg_scale', 1, {FCVAR_REPLICATED, FCVAR_ARCHIVE} ) -- How much damage the player takes from npcs and other sources
CreateConVar('coop_plr_deal_dmg_scale', 1, {FCVAR_REPLICATED, FCVAR_ARCHIVE} ) -- How much damage the player deals to npcs
CreateConVar('coop_heli_knockback_scale', 0.2, {FCVAR_ARCHIVE} ) -- Fraction of damage knockback kept by helicopters and gunships (0-1)

function GM:Initialize()
	local s = scripted_ents.Get("info_player_deathmatch")
	s.KeyValue = function(self, key, value)
		if(key == "StartDisabled" && tonumber(value) == 1) then
			self.disabled = true
		end
	end
	
	s.AcceptInput = function(self, inputName, activator, called, data)
		if(inputName == "Enable") then
			self.disabled = false
			GAMEMODE.RefreshOCSpawn = true
		elseif(inputName == "Disable") then
			self.disabled = true
			GAMEMODE.RefreshOCSpawn = true
		end
	end
	scripted_ents.Register(s,"info_player_deathmatch")
end

function GM:PlayerInitialSpawn(ply)
	-- Update player count
	local t = #player.GetAll()
	for k,v in pairs(ents.FindByClass("trigger_coop")) do
		if(v.percentage) then
			v:UpdatePlayerCount(t)
		end
	end

	-- Reset death counter
	ply.deaths = 0
	
	if(!TIMER.start) then TIMER:Start() end
	
	self.BaseClass:PlayerInitialSpawn(ply)
end

function GM:PostPlayerDeath( ply )
	if (ply.deaths) then
		ply.deaths = ply.deaths + 1
	end

	return false
end

function GM:PlayerPostThink(ply)
	if(self.RespawnJeep) then
		if(ply.CurrentJeep) then
			local j = ply.CurrentJeep
			if(j:GetPos():DistToSqr(ply:GetPos()) >= 4000000) then --2000 units away
				if(j.spawner) then
					j.spawner.JeepCount = j.spawner.JeepCount - 1
				end
				j:Remove()
				ply.CurrentJeep = nil
			end
		end
	end

	if (ply._Class == "mp_samus" && !ply:IsPowerSuitChargeBeamEnabled()) then
		ply:EnablePowerSuitBeam(1, true)
		ply:EnablePowerSuitMissileCombo(1, true)
		ply:EnablePowerSuitChargeBeam(true)
		ply:SetPowerSuitMaxAmmo("Missile", 25)

		ply:EnablePowerSuitVisor(1, true)
		ply:EnablePowerSuitVisor(2, false)
		ply:EnablePowerSuitVisor(3, true)
		ply:EnablePowerSuitVisor(4, true)

		ply:EnablePowerSuitSuit(3, true)

		ply:EnableMorphBall(true)
		ply:EnableMorphBallBombs(true)
		ply:SetPowerSuitPowerBombMaxAmmo(3)
		--ply:EnableMorphBallBoost(true)
	end
	
	self.BaseClass:PlayerPostThink(ply)
end

function GM:CanPlayerEnterVehicle(ply,vehicle,role)
	if(self.RespawnJeep && (vehicle:GetClass() == "prop_vehicle_jeep" || vehicle:GetClass() == "prop_vehicle_airboat") && vehicle.IsOwned) then
		return false
	end
	
	return self.BaseClass:CanPlayerEnterVehicle(ply,vehicle,role)
end

function GM:PlayerEnteredVehicle(ply,vehicle,role)
	if(self.RespawnJeep && (vehicle:GetClass() == "prop_vehicle_jeep" || vehicle:GetClass() == "prop_vehicle_airboat")) then
		vehicle.IsOwned = true
		ply.CurrentJeep = vehicle
	end
	
	self.BaseClass:PlayerEnteredVehicle(ply,vehicle,role)
end

function GM:PlayerLeaveVehicle(ply,vehicle)
	if(self.RespawnJeep && (vehicle:GetClass() == "prop_vehicle_jeep" || vehicle:GetClass() == "prop_vehicle_airboat")) then
		vehicle.IsOwned = false
	end
	
	self.BaseClass:PlayerLeaveVehicle(ply,vehicle)
end

function GM:PlayerDisconnected(ply)
	local t = #player.GetAll()
	for k,v in pairs(ents.FindByClass("trigger_coop")) do
		if(v.percentage) then
			v:UpdatePlayerCount(t)
		end
	end
	for k,v in pairs(ents.FindByClass("trigger_player_count")) do --it wont affect if it is a connect
		v:UpdatePlayerCount(t)
	end

	self.BaseClass:PlayerDisconnected(ply)
end

function GM:PlayerSpawn(ply)
	player_manager.SetPlayerClass(ply, "player_coop")
	
	-- Try equipping player
	timer.Simple(0.1, function()
		if (!IsValid(ply) || ply.coopSpawnedAtPlayer) then return end
		for k,v in pairs(ents.FindByClass("info_player_equip")) do
			v:Input("equipplayer", ply, nil)
		end
	end)

	self.BaseClass:PlayerSpawn(ply)
	
	ply:SetCustomCollisionCheck(true)
	FinishRespawn(ply)
end

function GM:InitPostEntity()
	for k,v in pairs(ents.FindByClass("trigger_multiple_oc")) do
		local ne = ents.Create("trigger_multiple")
		ne:SetPos(v:GetPos())
		ne:SetAngles(v:GetAngles())
		ne:SetName(v:GetName())
		ne:SetModel(v:GetModel())
		ne:SetKeyValue("spawnflags", v.spf)
		if(v.wa) then
			ne:SetKeyValue("wait", v.wa)
		end
		if(v.dis) then
			ne:SetKeyValue("StartDisabled", v.dis)
		end
		if (v.filter) then
			ne:SetKeyValue("filtername", v.filter) -- Leaving in incase it has some relevance
		end
		if(v.oc_out) then
			for _,o in pairs(v.oc_out) do
				ne:Fire("AddOutput",o,0)
			end
		end
		ne:Spawn()
		if(v.filter) then
			ne:SetSaveValue("m_hFilter",ents.FindByName(v.filter)[1]) -- This really is blatent cheating lmao
		end
		v:Remove()
	end
	for k,v in pairs(ents.FindByClass("trigger_once_oc")) do
		local ne = ents.Create("trigger_once")
		ne:SetPos(v:GetPos())
		ne:SetAngles(v:GetAngles())
		ne:SetName(v:GetName())
		ne:SetModel(v:GetModel())
		ne:SetKeyValue("spawnflags", v.spf)
		if(v.dis) then
			ne:SetKeyValue("StartDisabled", v.dis)
		end
		if (v.filter) then
			ne:SetKeyValue("filtername", v.filter)
		end
		if(v.oc_out) then
			for _,o in pairs(v.oc_out) do
				ne:Fire("AddOutput",o,0)
			end
		end
		ne:Spawn()
		if(v.filter) then
			ne:SetSaveValue("m_hFilter",ents.FindByName(v.filter)[1]) -- This really is blatent cheating lmao
		end
		v:Remove()
	end
	for k,v in pairs(ents.FindByClass("player_loadsaved")) do
		v:Remove()
	end
	for ent,replace in pairs(REPLACE_ENTS) do
		if(string.sub(ent,1,4) == "npc_" || string.sub(ent,1,8) == "monster_") then continue end
		for k,v in pairs(ents.FindByClass(ent)) do
			if(v:CreatedByMap()) then
				v:SetSolid(SOLID_NONE)
			
				-- Replace with random weapon or item
				local newEnt = replace
				local pos = v:GetPos()
				if (replace == "WEAPON_RANDOM") then
					math.randomseed(pos.x + pos.y + pos.z)
					local rand = math.random(1, table.Count(WEAPON_RANDOM))
					newEnt = WEAPON_RANDOM[rand]
				elseif (replace == "ITEM_RANDOM") then
					math.randomseed(pos.x + pos.y + pos.z)
					local rand = math.random(1, table.Count(ITEM_RANDOM))
					newEnt = ITEM_RANDOM[rand]
				end
				
				local ne = ents.Create(newEnt)
				ne:SetPos(pos)
				ne:SetAngles(v:GetAngles())
				ne:SetName(v:GetName())
				if(string.sub(ent,1,7) == "weapon_" || string.sub(ent,1,5) == "item_" || string.sub(ent,1,5) == "ammo_") then
					ne.oPos = v:GetPos()
					ne.oAng = v:GetAngles()
					ne.ei = v:EntIndex()
				end
					
				ne:Spawn()
				if(v.out) then
					for key,out in pairs(v.out) do
						ne:Fire("AddOutput",key.." "..out,0)
					end
				end
				v:Remove()
			end
		end
	end
	for k,v in pairs(ents.FindByClass("point_template")) do
		if(v:CreatedByMap()) then
			v:Respawn() --hopefully refreshes point_template?
		end
	end
	for k,v in pairs(ents.FindByClass("npc_turret_ceiling")) do
		v:SetHealth(350)
	end
	for k,v in pairs(ents.FindByClass("weapon_*")) do
		if(v:CreatedByMap()) then
			v:Spawn()
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
	for k,v in pairs(ents.FindByClass("item_health*")) do
		if(v:CreatedByMap()) then
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
	for k,v in pairs(ents.FindByClass("item_battery")) do
		if(v:CreatedByMap()) then
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
	for k,v in pairs(ents.FindByClass("item_ammo_*")) do
		if(v:CreatedByMap()) then
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
	for k,v in pairs(ents.FindByClass("ammo_*")) do
		if(v:CreatedByMap()) then
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
	for k,v in pairs(ents.FindByClass("item_box_buckshot")) do
		if(v:CreatedByMap()) then
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
	for k,v in pairs(ents.FindByClass("item_rpg_round")) do
		if(v:CreatedByMap()) then
			v.oPos = v:GetPos()
			v.oAng = v:GetAngles()
			v.ei = v:EntIndex()
		end
	end
end

local function RespawnEnt(ent,class,index,pos,ang,cmodel,amount,atype)
	if (IsValid(ent) && !IsValid(ent:GetOwner())) then -- Don't respawn entities that still exist (they should've been picked up and nullified)
		return
	end

	local e = ents.Create(class)
	e:SetPos(pos)
	e:SetAngles(ang)
	e.ei = index
	e.oPos = pos
	e.oAng = ang
	if(cmodel) then
		e.cmodel = cmodel
		e.AmmoAmount = amount
		e.AmmoType = atype
	end
	e:Spawn()
	e:EmitSound("weapons/stunstick/alyx_stunner2.wav")
end

local NPC_GRENADES = { npc_grenade_frag = true, grenade = true }

local function IsPlayerEnemy(npc)
	local ply = player.GetAll()[1]
	if (!IsValid(ply)) then return false end

	local disp = npc:Disposition(ply)
	return disp == D_HT || disp == D_FR
end

local function IsEnemySplash(target, dmginfo)
	if (!target:IsNPC() || !dmginfo:IsExplosionDamage() || !IsPlayerEnemy(target)) then return false end

	local attacker = dmginfo:GetAttacker()
	if (attacker == target) then return false end
	if (attacker:IsNPC()) then return IsPlayerEnemy(attacker) end

	-- A grenade whose thrower died is its own attacker
	local inflictor = dmginfo:GetInflictor()
	return !attacker:IsPlayer() && IsValid(inflictor) && NPC_GRENADES[inflictor:GetClass()] == true
end

function GM:EntityTakeDamage(target, dmginfo)
	if (DIFFICULTY.BlocksDamage(target, dmginfo) || IsEnemySplash(target, dmginfo)) then
		return true
	end

	local targetClass = target:GetClass()
	if (targetClass == "npc_helicopter" || targetClass == "npc_combinegunship") then
		target.PreDamageVelocity = target:GetVelocity()
	end

	if (target:IsPlayer()) then
		local inflictor = dmginfo:GetInflictor():GetClass()
		if (inflictor == "q3_rocket" || inflictor == "q3_grenade" || inflictor == "q3_bfg") then
			dmginfo:ScaleDamage(2.5)
		elseif (inflictor == "q3_plasma") then
			dmginfo:ScaleDamage(1.25)
		elseif (inflictor == "concussiveblast") then
			dmginfo:ScaleDamage(0.6)
		elseif (inflictor == "func_tank") then
			if (dmginfo:GetDamage() == 1) then
				dmginfo:ScaleDamage(8)
			elseif (dmginfo:GetDamage() > 20) then
				dmginfo:ScaleDamage(0.4)
			end
		elseif (inflictor == "monster_snark") then
			dmginfo:ScaleDamage(0.5)
		elseif (inflictor == "sent_sentry") then
			dmginfo:ScaleDamage(0)
		elseif (dmginfo:GetAttacker():IsNPC()) then
			local attackerClass = dmginfo:GetAttacker():GetClass()
			if (attackerClass == "npc_headcrab_black" || attackerClass == "npc_headcrab_poison") then
				return
			elseif (attackerClass == "npc_strider" && dmginfo:GetDamageType() == DMG_GENERIC) then
				dmginfo:ScaleDamage(0.6)
				return
			end
			
			local dmgScale = GetConVar('coop_plr_take_dmg_scale'):GetFloat() * DIFFICULTY.DamageScale()
			dmginfo:ScaleDamage(dmgScale)
		end
	elseif (target:IsNPC() && dmginfo:GetAttacker():IsPlayer()) then
		if (targetClass == "npc_helicopter" || targetClass == "npc_combinegunship" || targetClass == "npc_strider") then
			return
		elseif ((targetClass == "npc_antlionguard" || targetClass == "npc_hunter") && dmginfo:IsExplosionDamage()) then
			dmginfo:SetDamageType(DMG_BULLET)
		elseif (targetClass == "monster_barney" || targetClass == "monster_scientist") then
			return true
		end
		
		local dmgScale = GetConVar('coop_plr_deal_dmg_scale'):GetFloat()
		dmginfo:ScaleDamage(dmgScale)
	end
end

function GM:PostEntityTakeDamage(target, dmginfo, took)
	local preVel = target.PreDamageVelocity
	if (!preVel) then
		return
	end
	target.PreDamageVelocity = nil

	local scale = math.Clamp(GetConVar('coop_heli_knockback_scale'):GetFloat(), 0, 1)
	target:SetAbsVelocity(preVel + (target:GetVelocity() - preVel) * scale)
end

function GM:PlayerShouldTakeDamage(ply, attacker)
	if (attacker:IsValid() && attacker:IsPlayer() && ply != attacker) then
		return false
	end
	return true
end

function GM:ScalePlayerDamage(ply, hitgroup, dmginfo)
	local attacker = dmginfo:GetAttacker()
	if (attacker:GetClass() == "npc_monk") then
		dmginfo:ScaleDamage(0.25)
	end
end

function GM:Think()
	-- Limit player ammmo
	for _, ply in pairs(player.GetAll()) do
		local wep = ply:GetActiveWeapon()
		if (wep == nil) then
			continue
		end
		
		-- Primary ammo
		if(wep.GetPrimaryAmmoType) then
			local ammoNum = wep:GetPrimaryAmmoType()
			CheckMaxAmmo(ply, wep, ammoNum)
		end
		
		-- Secondary ammo
		if(wep.GetSecondaryAmmoType) then
			ammoNum = wep:GetSecondaryAmmoType()
			CheckMaxAmmo(ply, wep, ammoNum)
		end
	end

	-- Make NPCs detect players from anywhere
	for _,npc in pairs(ents.FindByClass("npc_*")) do
		if (!npc:IsNPC()) then continue end

		if (!IsValid(npc:GetEnemy())) then
			if (npc:GetCurrentSchedule() == SCHED_IDLE_STAND) then
				npc:SetSchedule(SCHED_PATROL_WALK)
			end
			if (NpcSensesAnywhere(npc)) then
				NpcCheckForEnemies(npc)
			end
		elseif (CurTime() >= (npc.coopNextEnemyThink || 0)) then
			npc.coopNextEnemyThink = CurTime() + NPC_ENEMY_THINK_INTERVAL
			NpcRetarget(npc)
			NpcJumpIfStuck(npc)
		end
	end

	-- Update active players
	local prevPlayerCount = activePlayerCount
	activePlayerCount = 0
	for _, ply in pairs(player.GetAll()) do
		if (!ply.IsAFK && (!ply.spec_mode || ply.spec_mode == OBS_MODE_NONE)) then
			activePlayerCount = activePlayerCount + 1
		end
	end

	if (prevPlayerCount != activePlayerCount) then
		UpdateDifficulty()
	end
end

NPC_ENEMY_THINK_INTERVAL = 0.5
NPC_RETARGET_DIST_RATIO = 0.25 -- Squared distances, so a new target must be under half as far
-- Other jumping NPCs, like antlions, hop around when they don't need to
NPC_STUCK_JUMPERS = { npc_fastzombie = true }
NPC_STUCK_TIME = 2
NPC_STUCK_RADIUS = 96 -- Moving further than this from where it started counts as progress
NPC_STUCK_PROGRESS = 32 -- Getting this much closer to the enemy counts as progress
NPC_STUCK_MIN_DIST = 128 -- Closer than this a melee NPC may just be attacking
NPC_JUMP_DISTS = { 48, 96, 144, 224, 320, 448, 576 } -- Horizontal distances to look for landing spots
NPC_JUMP_MAX_RISE = 64
NPC_JUMP_MAX_DROP = 512
NPC_JUMP_MAX_BELOW_ENEMY = 64
NPC_JUMP_MIN_GAIN = 64 -- A jump must end at least this much nearer the enemy
NPC_JUMP_APEXES = { 48, 16 } -- Tried in order, the lower one for low ceilings
NPC_JUMP_ARC_STEPS = 8

function NpcSensesAnywhere(npc)
	local class = npc:GetClass()
	return string.find(class, "zomb") || string.find(class, "headcrab") || string.find(class, "antlion") || class == "npc_manhack" || class == "npc_strider" || class == "npc_helicopter" || class == "npc_combinegunship"
end

function IsTargetablePlayer(ply)
	return IsValid(ply) && ply:Alive() && !IsSpec(ply) && !ply:IsFlagSet(FL_NOTARGET)
end

-- Changing a sleeping NPC's enemy wakes it
function NpcIsScriptedOrAsleep(npc)
	return npc:GetNPCState() == NPC_STATE_SCRIPT || npc:GetInternalVariable("m_SleepState") != 0 -- 0 is AISS_AWAKE
end

function NpcRetarget(npc)
	local enemy = npc:GetEnemy()
	if (!enemy:IsPlayer() || NpcIsScriptedOrAsleep(npc)) then return end

	local enemyLost = !IsTargetablePlayer(enemy)
	if (!enemyLost && npc:Visible(enemy) && !npc:IsUnreachable(enemy)) then return end

	local npcPos = npc:GetPos()
	local maxDist = enemyLost && math.huge || npcPos:DistToSqr(enemy:GetPos()) * NPC_RETARGET_DIST_RATIO
	local anywhere = NpcSensesAnywhere(npc)
	local best = nil

	for _, ply in ipairs(player.GetAll()) do
		if (ply != enemy && IsTargetablePlayer(ply) && npc:Disposition(ply) == D_HT) then
			local dist = npcPos:DistToSqr(ply:GetPos())
			if (dist < maxDist && (anywhere || npc:Visible(ply))) then
				best = ply
				maxDist = dist
			end
		end
	end

	if (best) then
		-- Otherwise the engine can switch straight back to the remembered enemy
		npc:ClearEnemyMemory(enemy)
		npc:SetEnemy(best)
		npc:UpdateEnemyMemory(best, best:GetPos())
	end
end

local JUMP_DIRS = {}
for i = 0, 7 do
	table.insert(JUMP_DIRS, Angle(0, i * 45, 0):Forward())
end
local ARC_LIFT = Vector(0, 0, 2)

local function IsActor(ent)
	return IsValid(ent) && (ent:IsNPC() || ent:IsPlayer())
end

-- Apex is the arc's height above its higher end
local function JumpVelocity(from, to, apex, gravity)
	local top = math.max(from.z, to.z) + apex
	local vz = math.sqrt(2 * gravity * (top - from.z))
	local airTime = (vz + math.sqrt(2 * gravity * (top - to.z))) / gravity
	local vel = Vector(to.x - from.x, to.y - from.y, 0) / airTime
	vel.z = vz
	return vel, airTime
end

local function ArcClear(npc, from, vel, airTime, gravity)
	local mins, maxs = npc:OBBMins(), npc:OBBMaxs()
	local prev = from + ARC_LIFT
	for i = 1, NPC_JUMP_ARC_STEPS do
		local t = airTime * i / NPC_JUMP_ARC_STEPS
		local point = from + ARC_LIFT + vel * t - Vector(0, 0, 0.5 * gravity * t * t)
		local tr = util.TraceHull({ start = prev, endpos = point, mins = mins, maxs = maxs, mask = MASK_NPCSOLID, filter = npc })
		if (tr.Hit) then return false end
		prev = point
	end
	return true
end

-- Velocity for a clear jump to walkable ground that ends nearer the enemy
local function FindJump(npc, enemyPos, gravity)
	local pos = npc:GetPos()
	local mins, maxs = npc:OBBMins(), npc:OBBMaxs()
	local maxDist = pos:Distance(enemyPos) - NPC_JUMP_MIN_GAIN
	local spots = {}

	local dirs = { Vector(enemyPos.x - pos.x, enemyPos.y - pos.y, 0):GetNormalized() }
	table.Add(dirs, JUMP_DIRS)

	for _, dir in ipairs(dirs) do
		for _, dist in ipairs(NPC_JUMP_DISTS) do
			local probe = pos + dir * dist
			local down = util.TraceHull({ start = Vector(probe.x, probe.y, pos.z + NPC_JUMP_MAX_RISE), endpos = Vector(probe.x, probe.y, pos.z - NPC_JUMP_MAX_DROP), mins = mins, maxs = maxs, mask = MASK_NPCSOLID, filter = npc })
			local spot = down.HitPos
			local toEnemy = spot:Distance(enemyPos)
			if (down.Hit && !down.StartSolid && down.HitNormal.z >= 0.7 && !IsActor(down.Entity)
				&& toEnemy < maxDist && spot.z >= enemyPos.z - NPC_JUMP_MAX_BELOW_ENEMY) then
				table.insert(spots, { pos = spot, toEnemy = toEnemy })
			end
		end
	end

	table.sort(spots, function(a, b) return a.toEnemy < b.toEnemy end)
	for _, spot in ipairs(spots) do
		for _, apex in ipairs(NPC_JUMP_APEXES) do
			local vel, airTime = JumpVelocity(pos, spot.pos, apex, gravity)
			if (ArcClear(npc, pos, vel, airTime, gravity)) then return vel, airTime end
		end
	end
end

-- Ground friction alone lets a landed NPC slide well past its landing spot
local function StopOnLanding(npc, airTime)
	local name = "CoopJumpLand" .. npc:EntIndex()
	local launched = CurTime()
	timer.Create(name, 0, 0, function()
		if (!IsValid(npc) || CurTime() > launched + airTime + 1) then
			timer.Remove(name)
		elseif (CurTime() > launched + 0.1 && npc:IsOnGround()) then
			npc:SetLocalVelocity(vector_origin)
			timer.Remove(name)
		end
	end)
end

-- For NPCs whose node graph has no usable way toward their enemy, like a ledge or a gap
function NpcJumpIfStuck(npc)
	local enemy = npc:GetEnemy()
	if (!NPC_STUCK_JUMPERS[npc:GetClass()] || !IsValid(enemy) || !enemy:IsPlayer() || !IsTargetablePlayer(enemy) || NpcIsScriptedOrAsleep(npc)) then
		npc.coopStuckEnemy = nil
		return
	end

	-- Pacing back and forth at an edge doesn't count as moving
	local pos = npc:GetPos()
	local enemyPos = enemy:GetPos()
	local dist = pos:Distance(enemyPos)
	if (npc.coopStuckEnemy != enemy || pos:Distance(npc.coopStuckOrigin) > NPC_STUCK_RADIUS || dist < npc.coopStuckBestDist - NPC_STUCK_PROGRESS) then
		npc.coopStuckEnemy = enemy
		npc.coopStuckOrigin = pos
		npc.coopStuckBestDist = dist
		npc.coopStuckSince = CurTime()
		return
	end

	if (CurTime() - npc.coopStuckSince < NPC_STUCK_TIME || !npc:IsOnGround()) then return end
	if (dist < NPC_STUCK_MIN_DIST) then return end

	npc.coopStuckSince = CurTime()
	local vel, airTime = FindJump(npc, enemyPos, GetConVar("sv_gravity"):GetFloat())
	if (!vel) then return end

	-- Its path movement would otherwise add to the jump
	npc:StopMoving()
	npc:SetGroundEntity(NULL)
	npc:SetLocalVelocity(vel)
	npc.coopStuckEnemy = nil
	StopOnLanding(npc, airTime)
end

function NpcCheckForEnemies(npc)
	local curEnt = nil
	local curEntPos = nil
	local curDist = math.huge

	local npcPos = npc:GetPos()

	for k, ply in pairs(player.GetAll()) do
		if (IsValid(ply) && ply:Health() > 0 && npc:Disposition(ply) == D_HT) then
			local plyPos = ply:GetPos()
			local dist = npcPos:DistToSqr(plyPos)

			if (dist < curDist) then
				curEnt = ply
				curEntPos = plyPos
				curDist = dist
			end
		end
	end

	-- Check for sentries
	for k, ent in pairs(ents.FindByClass("sent_sentry")) do
		if (IsValid(ent) && ent:Health() > 0) then
			local pos = ent:GetPos()
			local dist = npcPos:DistToSqr(pos)

			if (dist < curDist) then
				curEnt = ent
				curEntPos = pos
				curDist = dist
			end
		end
	end

	if (curEnt) then
		npc:SetEnemy(curEnt)
		npc:UpdateEnemyMemory(curEnt, curEntPos)
	end
end

function UpdateDifficulty()
	timer.Simple(1, function()
		local count = activePlayerCount
		local plrDealDmgScale = GetConVar("coop_plr_deal_dmg_scale")
		local plrTakeDmgScale = GetConVar("coop_plr_take_dmg_scale")
		if (count <= 1) then -- x0.85
			plrDealDmgScale:SetFloat(1)
			plrTakeDmgScale:SetFloat(0.9)
		elseif (count == 2) then
			plrDealDmgScale:SetFloat(0.85)
			plrTakeDmgScale:SetFloat(1.00)
		elseif (count == 3) then
			plrDealDmgScale:SetFloat(0.72)
			plrTakeDmgScale:SetFloat(1.1)
		elseif (count == 4) then
			plrDealDmgScale:SetFloat(0.61)
			plrTakeDmgScale:SetFloat(1.15)
		elseif (count == 5) then -- 0.9x
			plrDealDmgScale:SetFloat(0.55)
			plrTakeDmgScale:SetFloat(1.2)
		elseif (count == 6) then
			plrDealDmgScale:SetFloat(0.49)
			plrTakeDmgScale:SetFloat(1.25)
		elseif (count == 7) then
			plrDealDmgScale:SetFloat(0.44)
			plrTakeDmgScale:SetFloat(1.3)
		elseif (count == 8) then
			plrDealDmgScale:SetFloat(0.4)
			plrTakeDmgScale:SetFloat(1.35)
		elseif (count == 9) then -- x0.95
			plrDealDmgScale:SetFloat(0.38)
			plrTakeDmgScale:SetFloat(1.4)
		elseif (count == 10) then
			plrDealDmgScale:SetFloat(0.36)
			plrTakeDmgScale:SetFloat(1.45)
		elseif (count == 11) then
			plrDealDmgScale:SetFloat(0.34)
			plrTakeDmgScale:SetFloat(1.5)
		elseif (count == 12) then
			plrDealDmgScale:SetFloat(0.32)
			plrTakeDmgScale:SetFloat(1.55)
		end
	end)
end

function CheckMaxAmmo(ply, wep, ammoNum)
	if (ammoNum == -1) then
		return
	end

	local ammo = AMMONUM_TO_STRING[ammoNum]
	if (!ammo) then
		return
	end

	local maxAmmo = 999
	if (IS_CUSTOM_WEAPON[wep:GetClass()] && CLASS_CONFIG[ply._Class]) then
		maxAmmo = CLASS_CONFIG[ply._Class].MAX_AMMO[ammo]
	else
		maxAmmo = MAX_AMMO[ammo]
	end
	
	local currentAmmo = ply:GetAmmoCount(ammo)
	if (!currentAmmo || !maxAmmo) then
		return
	end

	if currentAmmo > maxAmmo then
		ply:SetAmmo(maxAmmo, ammo)
	end
end

function GM:PlayerCanPickupItem(ply, item)
	local itemClass = item:GetClass()
	local originalClass = itemClass

	if (REPLACE_AMMO[itemClass]) then
		itemClass = REPLACE_AMMO[itemClass]
	end
	
	-- Check for health/suit items
	if (itemClass == "item_healthkit" || itemClass == "item_healthvial") then
		if (ply:Health() == 100) then
			return false
		else
			TryDuplicateItem(item, itemClass)
			return true
		end
	elseif (itemClass == "item_battery") then
		if (ply:Armor() == 100 || ply._Class == "mp_samus") then
			return false
		else
			TryDuplicateItem(item, itemClass)
			return true
		end
	end
	
	if (itemClass == "item_custom") then
		local ammo = item.AmmoType
		local maxAmmo = MAX_AMMO[string.lower(ammo)]
		local currentAmmo = ply:GetAmmoCount(ammo)
		if currentAmmo >= maxAmmo then
			return false
		end
	end

	-- Metroid Prime class
	if (ply._Class && ply._Class == "mp_samus" && ply:GetPowerSuitAmmo("Missile") && ply:GetPowerSuitAmmo("Missile") < 25 && itemClass != "item_rpg_round") then
		ply:AddPowerSuitAmmo("Missile", 2)
		
		TryDuplicateItem(item, itemClass)
		return true
	end
	
	-- Limit max ammo
	if (ITEM_TO_AMMO[itemClass]) then -- Item exists in conversion table
		local ammo = ITEM_TO_AMMO[itemClass]
		local replacementAmmo = GetReplacementAmmoType(ply, ammo)
		if (replacementAmmo) then
			local maxAmmo = GetMaxAmmo(ply, replacementAmmo)

			-- Energy weapons
			local energyWep = GetEnergyWeapon(ply, ammo)
			if (energyWep) then
				local haloEnergyWep = ply:GetWeapon(energyWep)
				if (!IsValid(haloEnergyWep)) then
					return false
				end

				-- Check ammo capacity
				local currentClip = haloEnergyWep:Clip1()
				if currentClip >= maxAmmo then
					return false
				end

				local pickupAmmo = GetPickupAmmo(ply, replacementAmmo)
				haloEnergyWep:SetClip1(math.min(haloEnergyWep:Clip1() + pickupAmmo, haloEnergyWep:GetMaxClip1()))
				item:Remove()
				TryDuplicateItem(item, originalClass)

				return false
			end

			local currentAmmo = ply:GetAmmoCount(replacementAmmo)
			if currentAmmo >= maxAmmo then
				return false
			end

			local pickupAmmo = GetPickupAmmo(ply, replacementAmmo)
			ply:GiveAmmo(pickupAmmo, replacementAmmo)
			item:Remove()
			TryDuplicateItem(item, originalClass)

			return false
		else
			local maxAmmo = GetMaxAmmo(ply, ammo)
			local currentAmmo = ply:GetAmmoCount(ammo)
			if currentAmmo >= maxAmmo then
				return false
			end

			TryDuplicateItem(item, originalClass)
			return true
		end
	end

	TryDuplicateItem(item, originalClass)
    return true
end

function GetReplacementAmmoType(ply, ammo)
	if (ply._Class && CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].REPLACEMENT_AMMO && CLASS_CONFIG[ply._Class].REPLACEMENT_AMMO[ammo]) then
		return CLASS_CONFIG[ply._Class].REPLACEMENT_AMMO[ammo]
	end

	return ammo
end

function GetEnergyWeapon(ply, ammo)
	if (ply._Class && CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].ENERGY_WEAPON && CLASS_CONFIG[ply._Class].ENERGY_WEAPON[ammo]) then
		return CLASS_CONFIG[ply._Class].ENERGY_WEAPON[ammo]
	end

	return nil
end

function GetPickupAmmo(ply, ammo)
	if (ply._Class && CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].PICKUP_AMMO[ammo]) then
		return CLASS_CONFIG[ply._Class].PICKUP_AMMO[ammo]
	end

	return 10
end

function GetMaxAmmo(ply, ammo)
	if (ply._Class && CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].MAX_AMMO[ammo]) then
		return CLASS_CONFIG[ply._Class].MAX_AMMO[ammo]
	end

	return MAX_AMMO[ammo]
end

-- The HL2 weapon whose slot a class weapon fills
function GetSlotWeapon(ply, wepClass)
	if (ply._Class && CLASS_CONFIG[ply._Class]) then
		for slot, replacement in pairs(CLASS_CONFIG[ply._Class].REPLACEMENT_WEAPONS) do
			if (replacement == wepClass) then
				return slot
			end
		end
	end

	return REPLACE_WEAPON[wepClass] || wepClass
end

function GetClassWeapon(ply, slot)
	if (ply._Class && CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].REPLACEMENT_WEAPONS[slot]) then
		return CLASS_CONFIG[ply._Class].REPLACEMENT_WEAPONS[slot]
	end

	return slot
end

function GetSlotAmmo(slot)
	return WEP_TO_AMMO[slot]
end

function TryDuplicateItem(item, itemClass)
	if(item.ei) then
		local ei = item.ei
		local pos = item.oPos
		local ang = item.oAng
		local cmodel, amount, atype
		if(item.cmodel) then
			cmodel = item.cmodel
			amount = item.AmmoAmount
			atype = item.AmmoType
		end
		if(!timer.Exists("respawn_"..ei)) then
			timer.Create("respawn_"..ei, ITEM_RESPAWN_TIME, 1, function() RespawnEnt(item,itemClass,ei,pos,ang,cmodel,amount,atype) end)
		end
	end
end

function GM:PlayerCanPickupWeapon(ply, wep)
	local wepClass = wep:GetClass()
	local originalClass = wepClass

	-- If this is a custom weapon, then pick it up immediately
	if (IS_CUSTOM_WEAPON[wepClass]) then
		return true
	end

	if (REPLACE_WEAPON[wepClass]) then
		wepClass = REPLACE_WEAPON[wepClass]
	end

	-- Metroid Prime class
	if (CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].POWERSUIT_WEAPON) then
		if (wepClass == "weapon_slam" && ply:GetPowerSuitPowerBombAmmo() && ply:GetPowerSuitPowerBombAmmo() < 3) then
			ply:AddPowerSuitPowerBombAmmo(1)

			wep:Remove()
			TryDuplicateWeapon(wep, originalClass)

			return false
		end

		local powerSuitWeapon = CLASS_CONFIG[ply._Class].POWERSUIT_WEAPON[wepClass]
		if (powerSuitWeapon) then
			if (!ply:HasWeapon("weapon_mp_powersuit")) then -- Do not pickup the item if the player already has it
				ply:Give("weapon_mp_powersuit")
			end

			if (ply:IsPowerSuitBeamEnabled(powerSuitWeapon)) then
				return false
			end

			ply:EnablePowerSuitBeam(powerSuitWeapon, true)
			ply:EnablePowerSuitMissileCombo(powerSuitWeapon, true)

			wep:Remove()
			TryDuplicateWeapon(wep, originalClass)

			return false
		end
	end

	-- If the player is a custom class, look for a replacement weapon
	local wepClassOverride = nil
	if (CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].REPLACEMENT_WEAPONS[wepClass]) then
		wepClassOverride = CLASS_CONFIG[ply._Class].REPLACEMENT_WEAPONS[wepClass]
	elseif (wepClass != originalClass) then -- HL1 replacement weapon
		wepClassOverride = wepClass
	end

	if (wepClassOverride) then -- Equip player with custom weapon
		if wep:GetPrimaryAmmoType() == -1 || wepClassOverride == "tf_weapon_medigun" || wepClassOverride == "tf_weapon_pda" then -- Weapon type does not have ammo (crowbar, grav gun, etc)
			if (wepClassOverride) then
				if ply:HasWeapon(wepClassOverride) then -- Do not pickup the item if the player already has it
					return false
				else -- Player does not have this weapon, so equip it and duplicate if possible
					ply:Give(wepClassOverride)
					wep:Remove()
					TryDuplicateWeapon(wep, originalClass)
		
					return false -- Return false since player is manually being equipped
				end
			end
		end

		-- Pickup new weapon
		if (!ply:HasWeapon(wepClassOverride)) then
			ply:Give(wepClassOverride)
			wep:Remove()
			TryDuplicateWeapon(wep, originalClass)

			return false
		end

		local ammo = WEP_TO_AMMO[wepClassOverride]
		local maxAmmo
		if (CLASS_CONFIG[ply._Class]) then
			maxAmmo = CLASS_CONFIG[ply._Class].MAX_AMMO[ammo]
		else
			maxAmmo = MAX_AMMO[ammo]
		end

		if (!maxAmmo) then
			return false
		end

		-- Energy weapons
		if (CLASS_CONFIG[ply._Class] && CLASS_CONFIG[ply._Class].ENERGY_WEAPON && table.HasValue(CLASS_CONFIG[ply._Class].ENERGY_WEAPON, wepClassOverride)) then
			local haloEnergyWep = ply:GetWeapon(wepClassOverride)
			local currentClip = haloEnergyWep:Clip1()

			-- Check ammo capacity
			if currentClip >= maxAmmo then
				return false
			end

			local pickupAmmo = GetPickupAmmo(ply, ammo)
			haloEnergyWep:SetClip1(math.min(haloEnergyWep:Clip1() + pickupAmmo, haloEnergyWep:GetMaxClip1()))
			wep:Remove()
			TryDuplicateWeapon(wep, originalClass)

			return false
		end

		-- Check ammo capacity
		local currentAmmo = ply:GetAmmoCount(ammo)
		if currentAmmo >= maxAmmo then
			return false
		end
		
		local pickupAmmo = GetPickupAmmo(ply, ammo)
		ply:GiveAmmo(pickupAmmo, ammo)
		wep:Remove()
		TryDuplicateWeapon(wep, originalClass)

		return false
	else -- Equip player with HL2 weapon
		if wep:GetPrimaryAmmoType() == -1 then -- Weapon type does not have ammo (crowbar, grav gun, etc)
			if ply:HasWeapon(wepClass) then -- Do not pickup the item if the player already has it
				return false
			else -- Player does not have this weapon, so equip it and duplicate if possible
				TryDuplicateWeapon(wep, originalClass)
				return true
			end
		end

		local ammo = WEP_TO_AMMO[wepClass]
		if (!ammo) then
			print("Player attempting to pick up invalid weapon class: " .. wepClass)
			return false
		end
		local maxAmmo = MAX_AMMO[ammo]
		local currentAmmo = ply:GetAmmoCount(ammo)

		-- Pickup new weapon
		if !ply:HasWeapon(wepClass) then
			TryDuplicateWeapon(wep, originalClass)
			return true
		end
		
		-- Check ammo capacity
		if currentAmmo >= maxAmmo then
			return false
		end
		
		TryDuplicateWeapon(wep, originalClass)
		return true
	end
end

function TryDuplicateWeapon(wep, wepClass)
	if (wep.ei) then
		local ei = wep.ei
		local pos = wep.oPos
		local ang = wep.oAng
		if(!timer.Exists("respawn_"..ei)) then
			timer.Create("respawn_"..ei, WEAPON_RESPAWN_TIME, 1, function() RespawnEnt(wep,wepClass,ei,pos,ang) end)
		end
	end
end

function GM:OnEntityCreated( ent )
	local class = ent:GetClass()

	if (class == "rpg_missile" || class == "grenade_ar2" || class == "npc_grenade_frag") then
		ent:SetCollisionGroup(COLLISION_GROUP_NPC_ACTOR)
		return
	end

	-- "Use Only" stops the engine equipping players on spawn, so only Loadout arms them
	if (class == "game_player_equip") then
		timer.Simple(0, function()
			if (IsValid(ent)) then ent:AddSpawnFlags(1) end
		end)
		return
	end

	if (string.sub(class,1,4) != "npc_" && string.sub(class,1,8) != "monster_") then
		return
	end

	if (REPLACE_ENTS[class]) then
		timer.Simple(0.1,function()
			if (ent:IsValid() && ent:IsNPC()) then
				ent:SetSolid(SOLID_NONE)
				local ne = ents.Create(REPLACE_ENTS[class])
				ne:SetPos(ent:GetPos())
				ne:SetAngles(ent:GetAngles())
				
				if(game.GetMap() == "oc_zelda02_g") then
					ne:SetName("replaced_npc")
				else
					ne:SetName(ent:GetName())
				end
				
				for key,value in pairs(ent:GetKeyValues()) do
					if(key != "classname" && string.sub(key,1,2) != "On" && type(value) == "string") then
						ne:SetKeyValue(key,value)
					end
				end
			
				ne:Spawn()
				
				if(ent.chealth) then
					ne:SetHealth(ent.chealth)
				end
				
				if(ent.out) then
					for k,v in pairs(ent.out) do
						--PrintMessage( HUD_PRINTCONSOLE, "Added Output "..k.." "..v)
						ne:Fire("AddOutput",k.." "..v,0)
					end
				end

				ent:Remove()
			end
		end)
	else
		timer.Simple(0.1,function()
			if (ent:IsValid() && ent:IsNPC()) then
				if(ent.chealth) then
					ent:SetHealth(ent.chealth)
				end
			end
		end)
	end

	-- NPC Improvements
	timer.Simple(0.1,function()
		if (!ent:IsValid() || !ent:IsNPC()) then
			return
		end

		if (ent:GetClass() != "npc_barnacle") then -- For some reason lag compensation breaks barnacle animations
			ent:SetLagCompensated(true)
		end

		-- Improve NPC accuracy
		ent:SetCurrentWeaponProficiency(WEAPON_PROFICIENCY_GOOD)

		-- Increase player detection range
		if (ent:GetClass() != "npc_strider") then
			ent:Fire("SetMaxLookDistance", "99999")
		end

		-- Enable jumping
		--if (ent:SelectWeightedSequence(ACT_JUMP) != -1) then
		--	ent:CapabilitiesAdd(CAP_MOVE_JUMP)
		--end

		-- local players = player.GetAll()
		-- for k, v in pairs(players) do
		-- 	ent:AddEntityRelationship(v, D_HT)
		-- end

		-- Increase aggression
		if (class == "npc_stalker") then
			ent:SetSaveValue("m_iPlayerAggression", 1)
		end
	end)
end

local randselect = {
	"weapon_shotgun",
	"weapon_ar2",
	"weapon_smg1",
	"weapon_pistol"
}

local puzzleCount = 0

-- The engine creates its own entity instead of a SENT with the same class name, so SENT I/O methods must be called by hand
local function GetOverriddenMember(ent, name)
	if (ent:IsScripted()) then return end
	local stored = scripted_ents.GetStored(ent:GetClass())
	return stored && stored.t[name]
end

function GM:AcceptInput(ent, input, activator, caller, value)
	-- Puzzle manager
	if (ent.requiredPuzzles && string.lower(input) == "add") then
		puzzleCount = puzzleCount + 1
		PrintMessage(HUD_PRINTTALK, "[Puzzle Manager] Completed " .. puzzleCount .. "/" .. ent.requiredPuzzles .. " required puzzles.")
		if (puzzleCount == ent.requiredPuzzles) then
			PrintMessage(HUD_PRINTTALK, "[Puzzle Manager] All required puzzles have been completed!")
		end
	end

	local acceptInput = GetOverriddenMember(ent, "AcceptInput")
	if (acceptInput) then
		return acceptInput(ent, input, activator, caller, value)
	end
end

function GM:EntityKeyValue(e,k,v)
	local keyValue = GetOverriddenMember(e, "KeyValue")
	if (keyValue) then
		local override = keyValue(e, k, v)
		if (isstring(override)) then return override end
	end

	if (string.sub(k,1,2) == "On") then
		if (REPLACE_ENTS[e:GetClass()] && (string.sub(e:GetClass(),1,4) == "npc_" || string.sub(e:GetClass(),1,8) == "monster_")) then
			if (!e.out) then e.out = {} end
			--PrintMessage( HUD_PRINTCONSOLE, "Found Output "..k.." "..v)
			e.out[k] = v
		end
	end

	if (isOC && k == "health" && (string.sub(e:GetClass(),1,4) == "npc_" || string.sub(e:GetClass(),1,8) == "monster_")) then
		e.chealth = tonumber(v)
	end

	if (e:GetClass() == "trigger_multiple_oc" || e:GetClass() == "trigger_once_oc") then
		if (string.sub(k,1,2) == "On") then
			if (!e.oc_out) then e.oc_out = {} end
			table.insert(e.oc_out,k.." "..v)
		elseif (k == "spawnflags") then
			e.spf = v
		elseif (k == "wait") then
			e.wa = v
		elseif (k == "StartDisabled") then
			e.dis = v
		elseif (k == "filtername") then
			e.filter = v
		end
	elseif((e:GetClass() == "info_player_coop" || e:GetClass() == "info_player_start") && k == "StartDisabled") then
		if(tonumber(v) == 1) then
			e.disabled = true
		end
	elseif (e:GetClass() == "info_waypoint" && k == "text") then
		e:SetNetworkedString("text", v)
	elseif (e:GetClass() == "prop_vehicle_jeep" && k == "model") then
		return "models/buggy.mdl"
	end

	if (k == "NPCType" && REPLACE_ENTS[v]) then
		return REPLACE_ENTS[v]
	end
	
	if (k == "additionalequipment") then
		if(REPLACE_ENTS[v]) then
			return REPLACE_ENTS[v]
		end
		if(string.sub(v,1,7) == "custom_") then
			return "weapon_smg1"
		end
		if(v == "random") then
			return table.Random(randselect)
		end
	end
end

function GM:PlayerSelectSpawn( pl )
	local respawnSpot = SelectRespawnSpot(pl)
	if (respawnSpot) then
		return respawnSpot
	end

	if(self.currentspawn) then
		return self.currentspawn
	end
	
	-- Save information about all of the spawn points
	-- in a team based game you'd split up the spawns
	if ( !IsTableOfEntitiesValid( self.SpawnPoints ) ) then
	
		self.LastSpawnPoint = 0
		self.SpawnPoints = {}
		for k,v in pairs(ents.FindByClass( "info_player_deathmatch" )) do
			if(!v.disabled) then
				table.insert(self.SpawnPoints,v)
			end
		end
		if(!table.HasValue(rebelmaps,game.GetMap())) then
			self.SpawnPoints = table.Add( self.SpawnPoints, ents.FindByClass( "info_player_combine" ) )
		end
		self.SpawnPoints = table.Add( self.SpawnPoints, ents.FindByClass( "info_player_rebel" ) )
		for k,v in pairs(ents.FindByClass( "info_player_coop" )) do
			if(!v.disabled) then
				table.insert(self.SpawnPoints,v)
			end
		end
		if(table.Count(self.SpawnPoints) == 0) then
			for k,v in pairs(ents.FindByClass( "info_player_start" )) do
				if(!v.disabled) then
					table.insert(self.SpawnPoints,v)
				end
			end
		end
	elseif(self.RefreshOCSpawn) then
		for k,v in pairs(ents.FindByClass("info_player_deathmatch")) do
			if(v.disabled) then
				table.RemoveByValue(self.SpawnPoints, v)
			else
				table.insert(self.SpawnPoints, v)
			end
		end
		for k,v in pairs(ents.FindByClass("info_player_start")) do
			if(v.disabled) then
				table.RemoveByValue(self.SpawnPoints, v)
			else
				table.insert(self.SpawnPoints, v)
			end
		end
		self.RefreshOCSpawn = false
	end
	
	local Count = table.Count( self.SpawnPoints )
	
	if ( Count == 0 ) then
		Msg("[PlayerSelectSpawn] Error! No spawn points!\n")
		return nil
	end
	
	-- If any of the spawnpoints have a MASTER flag then only use that one.
	-- This is needed for single player maps.
	for k, v in pairs( self.SpawnPoints ) do
		
		if ( v:HasSpawnFlags( 1 ) ) then
			return v
		end
		
	end
	
	local ChosenSpawnPoint = nil
	
	-- Try to work out the best, random spawnpoint
	for i=0, Count do
	
		ChosenSpawnPoint = table.Random( self.SpawnPoints )

		if ( ChosenSpawnPoint &&
			ChosenSpawnPoint:IsValid() &&
			ChosenSpawnPoint:IsInWorld() &&
			ChosenSpawnPoint != pl:GetVar( "LastSpawnpoint" ) &&
			ChosenSpawnPoint != self.LastSpawnPoint ) then
			
			self.LastSpawnPoint = ChosenSpawnPoint
			pl:SetVar( "LastSpawnpoint", ChosenSpawnPoint )
			return ChosenSpawnPoint
			
		end
			
	end
	
	return ChosenSpawnPoint
	
end

function GM:GravGunOnPickedUp(ply, ent)
	if (ent:GetClass() == "npc_turret_floor") then
		for _, pl in pairs(player.GetAll()) do
			ent:AddEntityRelationship(pl, D_NU, 99)
		end
	end
end

function GM:GravGunPickupAllowed(ply, ent)
	if (ent:GetClass() == "mp_morphball") then
		return false
	end

	return true
end

function GM:GravGunPunt(ply, ent)
	if (ent:GetClass() == "mp_morphball") then
		return false
	end

	return true
end

function GM:OnNPCKilled(npc, attacker, inflictor)
	if (!attacker:IsValid() || !attacker:IsPlayer()) then
		return
	end
	
	local points = NPC_POINTS[npc:GetClass()]
	if (points) then
		attacker:AddFrags(points)
	end
	
	self.BaseClass:OnNPCKilled(npc, attacker, inflictor)
end