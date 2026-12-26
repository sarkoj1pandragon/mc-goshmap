execute if block 428 1 -33 minecraft:iron_door[open=false] run fill 428 1 -33 428 2 -33 minecraft:air replace minecraft:iron_door
execute unless block 428 1 -33 minecraft:iron_door[facing=east,half=lower,hinge=left,open=true,powered=false] run setblock 428 1 -33 minecraft:iron_door[facing=east,half=lower,hinge=left,open=true,powered=false]
execute unless block 428 2 -33 minecraft:iron_door[facing=east,half=upper,hinge=left,open=true,powered=false] run setblock 428 2 -33 minecraft:iron_door[facing=east,half=upper,hinge=left,open=true,powered=false]
execute if block 428 1 -32 minecraft:iron_door[open=false] run fill 428 1 -32 428 2 -32 minecraft:air replace minecraft:iron_door
execute unless block 428 1 -32 minecraft:iron_door[facing=east,half=lower,hinge=right,open=true,powered=false] run setblock 428 1 -32 minecraft:iron_door[facing=east,half=lower,hinge=right,open=true,powered=false]
execute unless block 428 2 -32 minecraft:iron_door[facing=east,half=upper,hinge=right,open=true,powered=false] run setblock 428 2 -32 minecraft:iron_door[facing=east,half=upper,hinge=right,open=true,powered=false]
