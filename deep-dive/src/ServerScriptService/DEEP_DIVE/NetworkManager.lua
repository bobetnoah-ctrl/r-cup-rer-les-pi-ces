local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:WaitForChild("DEEP_DIVE")
local shared = root:WaitForChild("Shared")
local GameConfig = require(shared:WaitForChild("GameConfig"))
local NetworkNames = require(shared:WaitForChild("NetworkNames"))

local NetworkManager = {}
local initialized = false

function NetworkManager.Initialize(playerManager)
	if initialized then
		return
	end

	assert(type(playerManager) == "table", "NetworkManager expects a player manager")
	assert(
		type(playerManager.GetPlayerData) == "function",
		"NetworkManager expects GetPlayerData"
	)

	local existingRemotes = root:FindFirstChild(GameConfig.RemotesFolderName)
	if existingRemotes then
		existingRemotes:Destroy()
	end

	local remotes = Instance.new("Folder")
	remotes.Name = GameConfig.RemotesFolderName
	remotes.Parent = root

	local getPlayerData = Instance.new("RemoteFunction")
	getPlayerData.Name = NetworkNames.GetPlayerData
	getPlayerData.Parent = remotes
	getPlayerData.OnServerInvoke = function(player)
		return playerManager.GetPlayerData(player)
	end

	initialized = true
end

return NetworkManager
