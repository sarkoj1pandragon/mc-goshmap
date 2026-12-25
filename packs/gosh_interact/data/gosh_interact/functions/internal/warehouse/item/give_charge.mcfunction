function gosh_interact:internal/warehouse/item/charge
execute if score #valid gosh.it.tmp matches 1 run return 0
clear @s minecraft:firework_star{gosh_interact:"c4_charge"}
function gosh_interact:internal/warehouse/item/prepare
execute if data storage gosh_interact:work slots[35] run return 0
loot give @s loot gosh_interact:charge
execute unless data entity @s Inventory[{id:"minecraft:firework_star",tag:{gosh_interact:"c4_charge"}}].tag.gosh_ticket run return 0
data modify storage gosh_interact:work received set from entity @s Inventory[{id:"minecraft:firework_star",tag:{gosh_interact:"c4_charge"}}].tag.gosh_ticket
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work received set from storage gosh_interact:work issue
execute if score #diff gosh.it.tmp matches 1 run return 0
data modify storage gosh_interact:state charge set from storage gosh_interact:work issue
scoreboard players set #valid gosh.it.tmp 1
