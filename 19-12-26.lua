local function Platform(x,y)
	local part1 = Instance.new("Part")
	part1.Size = Vector3.new(10,1,10)
	part1.Position = Vector3.new(x,y,0)
	part1.Anchored = true
	part1.Parent = workspace
end
local function createWallhop(height,amount,x,z,y)
	for i = 1, amount do
		local part = Instance.new("Part")
		part.Size = Vector3.new(1, height, 10)
		part.Position = Vector3.new(x,y + (height/2 + (i-1)*height),z)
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
local function makeObby(high)
    for i = 1,10 do
	    Platform(i*10-4.5,10*i-0.5)
	    createWallhop(1,10+high,i*10,0,10*i)
    end
end
makeObby(10)
