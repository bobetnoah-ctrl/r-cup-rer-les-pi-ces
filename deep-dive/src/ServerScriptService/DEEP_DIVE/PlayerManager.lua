local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local shared = ReplicatedStorage:WaitForChild("DEEP_DIVE"):WaitForChild("Shared")
local GameConfig = require(shared:WaitForChild("GameConfig"))

local PlayerManager = {}
local profiles = {}
local initialized = false

local function assertPlayer(player)
	assert(
		typeof(player) == "Instance" and player:IsA("Player"),
		"PlayerManager expects a Player instance"
	)
end

function PlayerManager.GetPlayerData(player)
	assertPlayer(player)

	local profile = profiles[player]
	if not profile then
		profile = GameConfig.CreateDefaultProfile()
		profiles[player] = profile
	end

	return profile
end

function PlayerManager.Initialize()
	if initialized then
		return
	end
	initialized = true

	Players.PlayerAdded:Connect(function(player)
		PlayerManager.GetPlayerData(player)
	end)

	Players.PlayerRemoving:Connect(function(player)
		profiles[player] = nil
	end)

	for _, player in ipairs(Players:GetPlayers()) do
		PlayerManager.GetPlayerData(player)
	end
end

return PlayerManager
