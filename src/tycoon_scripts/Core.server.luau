local tycoon = script.Parent.Parent

local mainItems = tycoon:FindFirstChild("main_items")
local values = tycoon:FindFirstChild("values")

-- asignar un owner value
mainItems.ownerDoor.Puerta.Touched:Connect(function(hit)
	
	-- revisar si el tycoon esta limpio o no
	if values.ownerValue.Value == nil then
		local player = game.Players:GetPlayerFromCharacter(hit.Parent)
		if player then
			local hasTycoon = player:FindFirstChild("hasTycoon")
			
			-- Verificamos que el jugador exista y que no tenga otro tycoon
			if hasTycoon and hasTycoon.Value == false then
				values.ownerValue.Value = player
				hasTycoon.Value = true
				
				print("tycoon asignado a: " .. player.Name)
				mainItems.ownerDoor.Puerta.CanTouch = false 
				mainItems.ownerDoor.Puerta.Transparency = 0.5
				mainItems.ownerDoor.Titulo.SurfaceGui.TextLabel.Text = tostring(values.ownerValue.Value).."'s Tycoon"
			end
		end
	end
end)