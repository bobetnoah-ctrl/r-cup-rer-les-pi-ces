local PlayerManager = require(script.Parent:WaitForChild("PlayerManager"))
local NetworkManager = require(script.Parent:WaitForChild("NetworkManager"))

PlayerManager.Initialize()
NetworkManager.Initialize(PlayerManager)

print("[DEEP DIVE] Phase 1 architecture initialized")
