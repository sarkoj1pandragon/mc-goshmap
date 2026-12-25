function gosh_interact:internal/warehouse/item/ledger
execute if score #valid gosh.it.tmp matches 1 run return 0
clear @s minecraft:book{gosh_interact:"intel_briefcase"}
function gosh_interact:internal/warehouse/item/prepare
execute if data storage gosh_interact:work slots[35] run return 0
loot give @s loot gosh_interact:ledger
execute unless data entity @s Inventory[{id:"minecraft:book",tag:{gosh_interact:"intel_briefcase"}}].tag.gosh_ticket run return 0
data modify storage gosh_interact:work received set from entity @s Inventory[{id:"minecraft:book",tag:{gosh_interact:"intel_briefcase"}}].tag.gosh_ticket
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work received set from storage gosh_interact:work issue
execute if score #diff gosh.it.tmp matches 1 run return 0
data modify storage gosh_interact:state ledger set from storage gosh_interact:work issue
scoreboard players set #valid gosh.it.tmp 1
