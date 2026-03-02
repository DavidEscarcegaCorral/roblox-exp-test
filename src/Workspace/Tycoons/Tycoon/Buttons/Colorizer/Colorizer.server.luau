local buttons = script.Parent:FindFirstChild("ColorizerButtons")
local bar = script.Parent:FindFirstChild("Bar")
local valuees = script.Parent.Parent.Parent.Values

for i, v in pairs(buttons:GetChildren()) do
	v.ClickDetector.MouseClick:Connect(function()
		valuees.DropColorValue.Value = v.BrickColor
		bar.BrickCOlor = v.BrickColor
	end)
end
