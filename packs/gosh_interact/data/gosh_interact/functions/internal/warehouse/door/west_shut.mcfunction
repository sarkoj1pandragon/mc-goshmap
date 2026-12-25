execute if block 372 0 -26 minecraft:iron_door[open=true] run fill 372 0 -26 372 1 -26 minecraft:air replace minecraft:iron_door
execute unless block 372 0 -26 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false] run setblock 372 0 -26 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
execute unless block 372 1 -26 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false] run setblock 372 1 -26 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]
execute if block 372 0 -25 minecraft:iron_door[open=true] run fill 372 0 -25 372 1 -25 minecraft:air replace minecraft:iron_door
execute unless block 372 0 -25 minecraft:iron_door[facing=east,half=lower,hinge=right,open=false,powered=false] run setblock 372 0 -25 minecraft:iron_door[facing=east,half=lower,hinge=right,open=false,powered=false]
execute unless block 372 1 -25 minecraft:iron_door[facing=east,half=upper,hinge=right,open=false,powered=false] run setblock 372 1 -25 minecraft:iron_door[facing=east,half=upper,hinge=right,open=false,powered=false]
