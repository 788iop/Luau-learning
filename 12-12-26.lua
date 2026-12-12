local players = {
	{Name = "Alex", Health = 100, Level = 15, Coins = 500},
	{Name = "Bob", Health = 0, Level = 25, Coins = 1200},
	{Name = "Charlie", Health = 45, Level = 5, Coins = 100},
	{Name = "David", Health = 10, Level = 12, Coins = 750},
	{Name = "Eve", Health = 80, Level = 30, Coins = 2000}
}
local lvlGreater10 = {
}
local alive = {
	
}
local dead = {
	
}
local max = 0
local maxName = nil
local total = 0
print('Всего игроков -',#players)
for index,value in ipairs(players) do
	if value.Health > 0 then
		table.insert(alive,value.Name)
	else
		table.insert(dead,value.Name)
	end
	if value.Level > 10 then
		table.insert(lvlGreater10,value.Name)
	end
	if value.Coins > max then
		max = value.Coins
		maxName = value.Name
	end
	total = total + value.Coins
end
print("Живы:")
for index,value in ipairs(alive) do
	print(value)
end
print('Погибли:')
for index,value in ipairs(dead) do
	print(value)
end
print('Уровень больше 10:')
for index,value in ipairs(lvlGreater10) do
	print(value)
end
print('Больше всего монет у',maxName,"-",max)
print('Общее количество монет:',total)
