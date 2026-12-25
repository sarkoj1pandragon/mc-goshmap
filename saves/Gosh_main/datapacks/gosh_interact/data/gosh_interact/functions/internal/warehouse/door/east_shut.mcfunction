execute if block 428 0 -33 minecraft:iron_door[open=true] run fill 428 0 -33 428 1 -33 minecraft:air replace minecraft:iron_door
execute unless block 428 0 -33 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false] run setblock 428 0 -33 minecraft:iron_door[facing=east,half=lower,hinge=left,open=false,powered=false]
execute unless block 428 1 -33 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false] run setblock 428 1 -33 minecraft:iron_door[facing=east,half=upper,hinge=left,open=false,powered=false]
execute if block 428 0 -32 minecraft:iron_door[open=true] run fill 428 0 -32 428 1 -32 minecraft:air replace minecraft:iron_door
execute unless block 428 0 -32 minecraft:iron_door[facing=east,half=lower,hinge=right,open=false,powered=false] run setblock 428 0 -32 minecraft:iron_door[facing=east,half=lower,hinge=right,open=false,powered=false]
execute unless block 428 1 -32 minecraft:iron_door[facing=east,half=upper,hinge=right,open=false,powered=false] run setblock 428 1 -32 minecraft:iron_door[facing=east,half=upper,hinge=right,open=false,powered=false]
