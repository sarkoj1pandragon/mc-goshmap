# 绑定局、货仓访问号、本人和领取序号。补领后旧件失效。
scoreboard players set #valid gosh.it.tmp 0
execute unless data storage gosh_interact:state ledger.serial run return 0
execute store result score #held gosh.it.tmp run clear @s minecraft:book{gosh_interact:"intel_briefcase"} 0
execute unless score #held gosh.it.tmp matches 1 run return 0
execute unless data entity @s Inventory[{id:"minecraft:book",tag:{gosh_interact:"intel_briefcase"}}].tag.gosh_ticket run return 0
data modify storage gosh_interact:work check set from storage gosh_interact:work session
data modify storage gosh_interact:work check.serial set from storage gosh_interact:state ledger.serial
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work check set from storage gosh_interact:state ledger
execute if score #diff gosh.it.tmp matches 1 run return 0
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work check set from entity @s Inventory[{id:"minecraft:book",tag:{gosh_interact:"intel_briefcase"}}].tag.gosh_ticket
execute if score #diff gosh.it.tmp matches 0 run scoreboard players set #valid gosh.it.tmp 1
