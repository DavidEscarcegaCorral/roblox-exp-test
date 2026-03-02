local buttons = script.Parent:FindFirstChild("ColorizerButtons")
local bar = script.Parent:FindFirstChild("Bar")
local values = script.Parent.Parent.Parent:FindFirstChild("Values")

if not buttons then
	warn("ColorizerButtons no encontrado")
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
		values.DropColorValue.Value = v.BrickColor
		bar.BrickColor = v.BrickColor
	end)
end
