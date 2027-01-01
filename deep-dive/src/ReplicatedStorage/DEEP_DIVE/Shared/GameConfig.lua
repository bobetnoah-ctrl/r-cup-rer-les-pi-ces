local GameConfig = {
	RootName = "DEEP_DIVE",
	RemotesFolderName = "Remotes",
}

function GameConfig.CreateDefaultProfile()
	return {
		Money = 0,
		MaxDepth = 0,
		OxygenTier = 1,
		FinsTier = 1,
		Eggs = {},
		Animals = {},
	}
end

return GameConfig
