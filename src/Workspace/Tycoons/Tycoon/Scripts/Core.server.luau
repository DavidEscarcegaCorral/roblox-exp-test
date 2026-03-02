local tycoon = script.Parent.Parent
local mainItems = tycoon:FindFirstChild("MainItems")
local values = tycoon:FindFirstChild("Values")

-- Cachear el servicio de player
local Players = game:GetService("Players")

-- validaciones
if not mainItems then
	warn("Directorio MainItems no encontrado")
	return
end
if not values then
	warn("Directorio Values no encontrado")
	return
end
if not mainItems:FindFirstChild("OwnerDoor") then
	warn("ownerDoor no ecnontrado")
	return
end

-- Guardar la conexion
local connection
connection = mainItems.OwnerDoor.Door.Touched:Connect(function(hit)
	if not values.OwnerValue.Value then
		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if player then
			if player:FindFirstChild("hasTycoon").Value == false then
				values.OwnerValue.Value = player
				-- Usando .Name para obtener el nombre del jugador directamente en vez de tostring()
				mainItems.OwnerDoor.Title.SurfaceGui.TextLabel.Text = values.OwnerValue.Value.Name .. "'s Tycoon"
				-- Desconectando el evento una vez asignado el owner para no desperdiciar recursos
				connection:Disconnect()
			end
		end
	end
end)
