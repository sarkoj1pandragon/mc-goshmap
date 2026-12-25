data modify storage gosh_interact:work slots set from entity @s Inventory
data remove storage gosh_interact:work slots[{Slot:-106b}]
data remove storage gosh_interact:work slots[{Slot:100b}]
data remove storage gosh_interact:work slots[{Slot:101b}]
data remove storage gosh_interact:work slots[{Slot:102b}]
data remove storage gosh_interact:work slots[{Slot:103b}]
execute if data storage gosh_interact:work slots[35] run tellraw @s {"text":"背包已满，请腾出一格再领取。","color":"yellow"}
execute if data storage gosh_interact:work slots[35] run return 0
scoreboard players add #serial gosh.it.tmp 1
data modify storage gosh_interact:work issue set from storage gosh_interact:work session
execute store result storage gosh_interact:work issue.serial int 1 run scoreboard players get #serial gosh.it.tmp
