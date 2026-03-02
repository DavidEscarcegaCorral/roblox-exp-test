local buttons = script.Parent:FindFirstChild("MaterializerButtons")
local bar = script.Parent:FindFirstChild("Bar")
local values = script.Parent.Parent.Parent:FindFirstChild("Values")

if not buttons then
	warn("MaterializerButtons no encontrado")
	return
end
if not bar then
	warn("Bar no encontrado")
	return
end
if not values then
	warn("Values no encontrado")
	return
end

for _, v in buttons:GetChildren() do
	v.ClickDetector.MouseClick:Connect(function()
		values.MaterialValue.Value = v.Material.Name
		bar.Material = v.Material.Name
	end)
end
