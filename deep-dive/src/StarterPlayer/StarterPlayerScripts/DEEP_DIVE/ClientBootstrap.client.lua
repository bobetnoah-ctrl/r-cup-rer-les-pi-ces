local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local root = ReplicatedStorage:WaitForChild("DEEP_DIVE")
local shared = root:WaitForChild("Shared")
local NetworkNames = require(shared:WaitForChild("NetworkNames"))

local remotes = root:WaitForChild("Remotes")
local getPlayerData = remotes:WaitForChild(NetworkNames.GetPlayerData)
local profile = getPlayerData:InvokeServer()

assert(
	type(profile) == "table"
		and type(profile.Money) == "number"
		and type(profile.MaxDepth) == "number",
	"Invalid player profile received from server"
)

local localPlayer = Players.LocalPlayer
assert(localPlayer, "LocalPlayer is unavailable")

print(string.format(
	"[DEEP DIVE] %s connected | money=%s | maxDepth=%s",
	localPlayer.Name,
	tostring(profile.Money),
	tostring(profile.MaxDepth)
))
