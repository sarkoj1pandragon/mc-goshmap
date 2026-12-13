execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_hub:waypoints slot2.pos run tellraw @s {"text":"传送点 2 还没有记录。","color":"red"}
execute unless data storage gosh_hub:waypoints slot2.pos run return 0
data modify storage gosh_hub:runtime target set from storage gosh_hub:waypoints slot2
function gosh_hub:internal/tp/travel
execute if data storage gosh_hub:runtime {arrived:1b} run tellraw @s {"text":"已传送至传送点 2。","color":"green"}
