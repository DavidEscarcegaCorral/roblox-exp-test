--Cachear el servicio de Players
local Players = game:GetService("Players")

Players.PlayerAdded:Connect(function(player)
	local leaderstats = Instance.new("Folder")
	leaderstats.Name = "leaderstats"
	leaderstats.Parent = player

	-- Stat de dinero visible en el leaderboard
	local cash = Instance.new("IntValue")
	cash.Name = "Cash"
	cash.Value = 0
	cash.Parent = leaderstats

	-- Variable para saber si el jugador tiene ya un tycoon
	local hasTycoon = Instance.new("BoolValue")
	hasTycoon.Name = "hasTycoon"
	hasTycoon.Value = false
	hasTycoon.Parent = player
end)
