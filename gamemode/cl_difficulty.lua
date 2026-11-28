surface.CreateFont("CoopDifficultyTag", { font = "Verdana", size = 16, weight = 700, antialias = true })

-- Indexed by difficulty level; Normal shows nothing
local LEVEL_TAGS = { [1] = "HARD", [2] = "INSANE" }

hook.Add("HUDPaint", "CoopDifficultyTag", function()
	local parts = {}
	local tag = LEVEL_TAGS[GetGlobalInt("CoopDifficulty", 0)]
	if (tag) then table.insert(parts, tag) end
	if (GetGlobalBool("CoopRandomizer", false)) then table.insert(parts, "RANDOMIZER") end
	if (#parts == 0) then return end

	draw.SimpleText(table.concat(parts, " | "), "CoopDifficultyTag", ScrW() - 16, 16, Color(236, 240, 241, 200), TEXT_ALIGN_RIGHT, TEXT_ALIGN_TOP)
end)

-- Evolve only autocompletes chat commands that belong to one of its plugins
if (evolve && evolve.plugins) then
	local plugin = {
		Title = "Coop Difficulty Votes",
		Description = "Ask to change the difficulty or randomizer.",
		ChatCommand = { "changedifficulty", "votedifficulty", "difficulty", "voterandomizer", "randomizer" },
		Usage = { "<normal|hard|insane>", "<normal|hard|insane>", "<normal|hard|insane>", "[on|off]", "[on|off]" },
	}

	-- Evolve's client loads after the gamemode and moves staged plugins into evolve.plugins
	if (evolve.installed) then
		if (!evolve:FindPlugin(plugin.Title)) then table.insert(evolve.plugins, plugin) end
	else
		table.insert(evolve.stagedPlugins, plugin)
	end
end
