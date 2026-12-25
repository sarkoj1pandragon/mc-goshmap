scoreboard players set #open gosh.it.tmp 0
execute unless block -19 -12 -442 minecraft:dark_oak_door[half=lower] run return 0
execute unless block -19 -12 -441 minecraft:dark_oak_door[half=lower] run return 0
execute if block -20 -12 -442 minecraft:air if block -20 -11 -442 minecraft:air if block -20 -12 -441 minecraft:air if block -20 -11 -441 minecraft:air run scoreboard players set #open gosh.it.tmp 1
