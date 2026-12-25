# 签发来源固定在击杀怀特时的 1B 操作号，过关后仍可核验。重发会废弃旧序号。
scoreboard players set #card gosh.it.tmp 0
execute unless data storage gosh_interact:state ticket.serial run return 0
execute unless data storage gosh_interact:work expect.card_source run return 0
execute unless data storage gosh_interact:work expect.run_id run return 0
data modify storage gosh_interact:work check set from storage gosh_interact:work expect
data modify storage gosh_interact:work check.owner set from entity @s UUID
data modify storage gosh_interact:work check.serial set from storage gosh_interact:state ticket.serial
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work check set from storage gosh_interact:state ticket
execute if score #diff gosh.it.tmp matches 1 run return 0
execute store result score #held gosh.it.tmp run clear @s minecraft:paper{gosh_interact:"keycard_warehouse"} 0
execute unless score #held gosh.it.tmp matches 1 run return 0
execute unless data entity @s Inventory[{id:"minecraft:paper",tag:{gosh_interact:"keycard_warehouse"}}].tag.gosh_ticket run return 0
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work check set from entity @s Inventory[{id:"minecraft:paper",tag:{gosh_interact:"keycard_warehouse"}}].tag.gosh_ticket
execute if score #diff gosh.it.tmp matches 0 run scoreboard players set #card gosh.it.tmp 1
