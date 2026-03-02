local values = script.Parent.Parent.Parent.Parent.Values

if not values then
	warn("Values no encontrado")
	return
end

script.Parent.Touched:Connect(function(hit)
	if hit.Name == "DropperPart" and hit:IsA("BasePart") then
		local cashValue = hit:FindFirstChild("CashValue")

		if not cashValue then
			return
		end

		values.MoneyValue.Value += cashValue.value

		hit:Destroy()
	end
end)
