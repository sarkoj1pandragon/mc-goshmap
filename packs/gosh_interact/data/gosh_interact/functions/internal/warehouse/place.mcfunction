scoreboard players set #show gosh.it.tmp 0
execute if data storage gosh_interact:work task{stage:30} unless data storage gosh_interact:work task.warehouse{used:1b} positioned 366.22 0.65 -1.5 if entity @s[distance=..36] if block 365 1 -2 minecraft:waxed_exposed_cut_copper run scoreboard players set #show gosh.it.tmp 1
execute if score #show gosh.it.tmp matches 1 positioned 366.22 0.65 -1.5 run function gosh_interact:internal/warehouse/place/power
execute if score #show gosh.it.tmp matches 0 run kill @e[tag=gosh.it.power]
scoreboard players set #show gosh.it.tmp 0
execute if data storage gosh_interact:work task{stage:30} unless data storage gosh_interact:work task.warehouse{west:1b} positioned 371.5 0.75 -23.5 if entity @s[distance=..36] if block 372 1 -24 minecraft:iron_block run scoreboard players set #show gosh.it.tmp 1
execute if score #show gosh.it.tmp matches 1 positioned 371.5 0.75 -23.5 run function gosh_interact:internal/warehouse/place/west
execute if score #show gosh.it.tmp matches 0 run kill @e[tag=gosh.it.west]
scoreboard players set #show gosh.it.tmp 0
execute if data storage gosh_interact:work task{stage:30} unless data storage gosh_interact:work task.warehouse{front:1b} unless data storage gosh_interact:work task.warehouse.rolling positioned 393.5 0.75 -18.45 if entity @s[distance=..36] if block 393 1 -20 minecraft:iron_block run scoreboard players set #show gosh.it.tmp 1
execute if score #show gosh.it.tmp matches 1 positioned 393.5 0.75 -18.45 run function gosh_interact:internal/warehouse/place/front
execute if score #show gosh.it.tmp matches 0 run kill @e[tag=gosh.it.front]
scoreboard players set #show gosh.it.tmp 0
execute if data storage gosh_interact:work task{stage:40} unless data storage gosh_interact:work task.warehouse.fuse unless data storage gosh_interact:work task.warehouse{breached:1b} positioned 400.5 0.6 -86.5 if entity @s[distance=..36] if block 400 0 -88 minecraft:iron_door run scoreboard players set #show gosh.it.tmp 1
execute if score #show gosh.it.tmp matches 1 positioned 400.5 0.6 -86.5 run function gosh_interact:internal/warehouse/place/plant
execute if score #show gosh.it.tmp matches 0 run kill @e[tag=gosh.it.plant]
scoreboard players set #show gosh.it.tmp 0
execute if data storage gosh_interact:work task{warehouse:{breached:1b}} positioned 400.5 1 -100.5 if entity @s[distance=..36] if block 400 0 -101 refurbished_furniture:dark_oak_desk run scoreboard players set #show gosh.it.tmp 1
execute if score #show gosh.it.tmp matches 1 positioned 400.5 1 -100.5 run function gosh_interact:internal/warehouse/place/ledger
execute if score #show gosh.it.tmp matches 0 run kill @e[tag=gosh.it.ledger]
scoreboard players set #show gosh.it.tmp 0
execute if data storage gosh_interact:work task{stage:50,ledger_verified:1b} positioned 402.4 0.55 -123.5 if entity @s[distance=..36] if block 403 1 -124 minecraft:gray_stained_glass run scoreboard players set #show gosh.it.tmp 1
execute if score #show gosh.it.tmp matches 1 positioned 402.4 0.55 -123.5 run function gosh_interact:internal/warehouse/place/evac
execute if score #show gosh.it.tmp matches 0 run kill @e[tag=gosh.it.evac]
