function gosh_interact:internal/task
# 退出货仓或换局后也收门。旧存档即使停在编辑状态，也可以就地校正装卸口高度。
execute if loaded 428 0 -33 if loaded 428 0 -32 if block 429 0 -32 minecraft:deepslate_bricks if block 428 4 -32 minecraft:waxed_weathered_cut_copper run function gosh_interact:internal/warehouse/door/east
execute if loaded 411 0 -83 if block 411 0 -83 framedblocks:framed_iron_door run function gosh_interact:internal/warehouse/door/secret
execute if data storage gosh_interact:state session unless data storage gosh_interact:work task{scene:"s2"} run function gosh_interact:internal/warehouse/clear
execute if data storage gosh_interact:work task{settled:1b} run kill @e[tag=gosh.it.s2]
execute unless data storage gosh_interact:work task{playable:1b} run return 0
execute if data storage gosh_interact:work task{scene:"s2"} if data storage gosh_interact:work task.visit run function gosh_interact:internal/warehouse/tick
# CP-15 重试和重新开局都不继承旧物。合法取卡后，在离开地下前始终保留残敌。
execute unless data storage gosh_interact:work task.card_source if data entity @s Inventory[{id:"minecraft:paper",tag:{gosh_interact:"keycard_warehouse"}}] run clear @s minecraft:paper{gosh_interact:"keycard_warehouse"}
execute unless data storage gosh_interact:work task.card_source run data remove storage gosh_interact:state ticket
execute unless data storage gosh_interact:work task.card_source unless data storage gosh_interact:work task{ledger_verified:1b} run data remove storage gosh_interact:state restored
execute unless data storage gosh_interact:state restored run data remove storage gosh_interact:state pending_inv
execute if loaded -20 -12 -442 unless data storage gosh_interact:work task{passage_open:1b} run function gosh_interact:internal/door/lock
execute if data storage gosh_interact:work task{stage:15} positioned 0.5 -11 -444.5 if entity @s[distance=..44] run function gosh_interact:internal/table/place
execute unless data storage gosh_interact:work task{stage:15} run kill @e[tag=gosh.it.desk]
execute if data storage gosh_interact:work task{stage:20,escaped:1b} positioned -16.5 0 -377.5 if entity @s[distance=..45] run function gosh_interact:internal/car/place
execute unless data storage gosh_interact:work task{stage:20,escaped:1b} run kill @e[tag=gosh.it.vehicle]
execute if data storage gosh_interact:work task{stage:20,escaped:1b} run function gosh_interact:internal/card/restore
execute if data storage gosh_interact:work task{scene:"s2"} run function gosh_interact:internal/card/restore
