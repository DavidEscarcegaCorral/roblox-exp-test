game.Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder", player)
	leaderstats.Name = "leaderstats"

	-- variable para saber si el jugador tiene ya un tycoon
	local hasTycoon = Instance.new("BoolValue", player)
	hasTycoon.Name = "hasTycoon"
	hasTycoon.Value = false
end)