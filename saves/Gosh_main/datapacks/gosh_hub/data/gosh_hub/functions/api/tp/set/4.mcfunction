execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
data remove storage gosh_hub:waypoints slot4
data modify storage gosh_hub:waypoints slot4.pos set from entity @s Pos
data modify storage gosh_hub:waypoints slot4.dim set from entity @s Dimension
tellraw @s [{"text":"已将当前位置记录为传送点 4。","color":"green"}]
function gosh_hub:api/tp
