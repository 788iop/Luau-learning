local function createWallhop(height,amount,x,z)
	for i = 1, amount do
		local part = Instance.new("Part")
		part.Size = Vector3.new(1, height, 10)
		part.Position = Vector3.new(x, height/2 + (i-1)*height, z)
		part.Name = "Part" .. i
		part.Anchored = true
		part.Parent = workspace

		if i % 2 == 1 then
			part.Color = Color3.new(1, 1, 1)
		else
			part.Color = Color3.new(0, 0, 0)
		end
	end
end
for i = 1, 10,0.5 do
	createWallhop(i,(10*2) / i,20,20*(2*i))
end
