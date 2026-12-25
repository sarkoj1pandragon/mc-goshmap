execute if block 399 0 -108 minecraft:iron_door[open=true] run fill 399 0 -108 399 1 -108 minecraft:air replace minecraft:iron_door
execute unless block 399 0 -108 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false,powered=false] run setblock 399 0 -108 minecraft:iron_door[facing=north,half=lower,hinge=left,open=false,powered=false]
execute unless block 399 1 -108 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false,powered=false] run setblock 399 1 -108 minecraft:iron_door[facing=north,half=upper,hinge=left,open=false,powered=false]
execute if block 400 0 -108 minecraft:iron_door[open=true] run fill 400 0 -108 400 1 -108 minecraft:air replace minecraft:iron_door
execute unless block 400 0 -108 minecraft:iron_door[facing=north,half=lower,hinge=right,open=false,powered=false] run setblock 400 0 -108 minecraft:iron_door[facing=north,half=lower,hinge=right,open=false,powered=false]
execute unless block 400 1 -108 minecraft:iron_door[facing=north,half=upper,hinge=right,open=false,powered=false] run setblock 400 1 -108 minecraft:iron_door[facing=north,half=upper,hinge=right,open=false,powered=false]
fill 401 0 -108 401 2 -108 minecraft:deepslate_tiles replace minecraft:air
