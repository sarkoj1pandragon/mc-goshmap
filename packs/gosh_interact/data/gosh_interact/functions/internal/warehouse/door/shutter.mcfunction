scoreboard players set #roll gosh.it.tmp 60
execute if data storage gosh_interact:work task.warehouse.rolling store result score #roll gosh.it.tmp run data get storage gosh_interact:work task.warehouse.rolling
execute if data storage gosh_interact:work task.warehouse{front:1b} run scoreboard players set #roll gosh.it.tmp 0
execute if score #roll gosh.it.tmp matches 1.. unless block 395 0 -20 minecraft:iron_block run fill 395 0 -20 405 0 -20 minecraft:iron_block replace minecraft:air
execute if score #roll gosh.it.tmp matches ..0 if block 395 0 -20 minecraft:iron_block run fill 395 0 -20 405 0 -20 minecraft:air replace minecraft:iron_block
execute if score #roll gosh.it.tmp matches 1.. unless block 395 1 -20 minecraft:iron_block run fill 395 1 -20 405 1 -20 minecraft:iron_block replace minecraft:air
execute if score #roll gosh.it.tmp matches ..0 if block 395 1 -20 minecraft:iron_block run fill 395 1 -20 405 1 -20 minecraft:air replace minecraft:iron_block
execute if score #roll gosh.it.tmp matches 31.. unless block 395 2 -20 minecraft:iron_block run fill 395 2 -20 405 2 -20 minecraft:iron_block replace minecraft:air
execute if score #roll gosh.it.tmp matches ..30 if block 395 2 -20 minecraft:iron_block run fill 395 2 -20 405 2 -20 minecraft:air replace minecraft:iron_block
execute if score #roll gosh.it.tmp matches 16.. unless block 395 3 -20 minecraft:iron_block run fill 395 3 -20 405 3 -20 minecraft:iron_block replace minecraft:air
execute if score #roll gosh.it.tmp matches ..15 if block 395 3 -20 minecraft:iron_block run fill 395 3 -20 405 3 -20 minecraft:air replace minecraft:iron_block
execute if score #roll gosh.it.tmp matches 6.. unless block 395 4 -20 minecraft:iron_block run fill 395 4 -20 405 4 -20 minecraft:iron_block replace minecraft:air
execute if score #roll gosh.it.tmp matches ..5 if block 395 4 -20 minecraft:iron_block run fill 395 4 -20 405 4 -20 minecraft:air replace minecraft:iron_block
