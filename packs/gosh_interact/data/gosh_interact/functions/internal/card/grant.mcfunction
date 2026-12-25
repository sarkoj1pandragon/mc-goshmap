function gosh_interact:internal/card/verify
execute if score #card gosh.it.tmp matches 1 run return 0
execute unless data storage gosh_interact:work task{playable:1b,card_eligible:1b} run return 0
execute unless data storage gosh_interact:work expect.card_source run return 0
execute unless data storage gosh_interact:work expect.run_id run return 0
clear @s minecraft:paper{gosh_interact:"keycard_warehouse"}
# 只算主背包和快捷栏，满包不掉地、不作废旧凭据。
data modify storage gosh_interact:work slots set from entity @s Inventory
data remove storage gosh_interact:work slots[{Slot:-106b}]
data remove storage gosh_interact:work slots[{Slot:100b}]
data remove storage gosh_interact:work slots[{Slot:101b}]
data remove storage gosh_interact:work slots[{Slot:102b}]
data remove storage gosh_interact:work slots[{Slot:103b}]
execute if data storage gosh_interact:work slots[35] run tellraw @s {"text":"背包已满。腾出一格后再领门禁卡。","color":"yellow"}
execute if data storage gosh_interact:work slots[35] run return 0
scoreboard players add #serial gosh.it.tmp 1
data modify storage gosh_interact:work issue set from storage gosh_interact:work expect
data modify storage gosh_interact:work issue.owner set from entity @s UUID
execute store result storage gosh_interact:work issue.serial int 1 run scoreboard players get #serial gosh.it.tmp
loot give @s loot gosh_interact:card
execute unless data entity @s Inventory[{id:"minecraft:paper",tag:{gosh_interact:"keycard_warehouse"}}].tag.gosh_ticket run return 0
data modify storage gosh_interact:work received set from entity @s Inventory[{id:"minecraft:paper",tag:{gosh_interact:"keycard_warehouse"}}].tag.gosh_ticket
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work received set from storage gosh_interact:work issue
execute if score #diff gosh.it.tmp matches 1 run return 0
data modify storage gosh_interact:state ticket set from storage gosh_interact:work issue
scoreboard players set #card gosh.it.tmp 1
