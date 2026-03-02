local tycoon = script.Parent.Parent.Parent
local dropperPartsFolder = tycoon:FindFirstChild("DropperParts")
local dropColorValue = tycoon:FindFirstChild("Values").DropColorValue
local materialValue = tycoon:FindFirstChild("Values").MaterialValue
local spawner = script.Parent:FindFirstChild("Spawner")

local billboardGui = game.ReplicatedStorage:FindFirstChild("BillboardGui")

if not dropperPartsFolder then
	warn("DropperParts no encontrado")
	return
end
if not spawner then
	warn("Spawner no encontrado")
	return
end
if not billboardGui then
	warn("BillboardGui no encontrado")
	return
end

while true do
	task.wait(3)

	local part = Instance.new("Part")

	part.Size = Vector3.new(1, 1, 1)
	part.BrickColor = dropColorValue.Value
	part.Material = materialValue.Value
	part.Name = "DropperPart"
	part.CFrame = spawner.CFrame
	part.Parent = dropperPartsFolder

	local cashValue = Instance.new("IntValue")

	cashValue.Value = 5
	cashValue.Name = "CashValue"
	cashValue.Parent = part

	local cloneGui = billboardGui:Clone()
	cloneGui.Frame.TextLabel.Text = "$" .. cashValue.Value .. " Cash"
	cloneGui.Parent = part

	game.Debris:AddItem(part, 15)
end
