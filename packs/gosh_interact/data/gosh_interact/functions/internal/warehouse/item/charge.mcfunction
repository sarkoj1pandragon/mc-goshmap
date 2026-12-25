# 绑定局、货仓访问号、本人和领取序号。补领后旧件失效。
scoreboard players set #valid gosh.it.tmp 0
execute unless data storage gosh_interact:state charge.serial run return 0
execute store result score #held gosh.it.tmp run clear @s minecraft:firework_star{gosh_interact:"c4_charge"} 0
execute unless score #held gosh.it.tmp matches 1 run return 0
execute unless data entity @s Inventory[{id:"minecraft:firework_star",tag:{gosh_interact:"c4_charge"}}].tag.gosh_ticket run return 0
data modify storage gosh_interact:work check set from storage gosh_interact:work session
data modify storage gosh_interact:work check.serial set from storage gosh_interact:state charge.serial
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work check set from storage gosh_interact:state charge
execute if score #diff gosh.it.tmp matches 1 run return 0
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work check set from entity @s Inventory[{id:"minecraft:firework_star",tag:{gosh_interact:"c4_charge"}}].tag.gosh_ticket
execute if score #diff gosh.it.tmp matches 0 run scoreboard players set #valid gosh.it.tmp 1
