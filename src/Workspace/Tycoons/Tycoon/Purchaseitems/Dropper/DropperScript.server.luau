local tycoon = script.Parent.Parent.Parent
local dropperPartsFolder = tycoon:FindFirstChild("DropperParts")
local dropColorValue = tycoon:FindFirstChild("Values").DropColorValue
local materialValue = tycoon:FindFirstChild("Values").MaterialValue

local billboardGui = game.ReplicatedStorage:FindFirstChild("BillboardGui")

while wait(3) do
	local cloneGui = billboardGui:Clone()
	
	local part = Instance.new("Part", dropperPartsFolder)
	part.Size = Vector3.new(1,1,1)
	part.Name = "DropperPart"
	
    -- Varaible para controlar el valor del efectivo dek drop
	local cashValue = Instance.new("IntValue", part)
	cashValue.Value = 5
    cashValue.Name = "cashValue"
    
	cloneGui.Parent = part
    cloneGui.Frame.TextLabel.Text = "$"..cashValue.Value.." Cash"

    game.Debris:AddItem(part, 15)
	
end