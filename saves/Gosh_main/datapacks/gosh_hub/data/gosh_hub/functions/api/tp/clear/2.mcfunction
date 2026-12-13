execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
data remove storage gosh_hub:waypoints slot2
tellraw @s [{"text":"已清除传送点 2。","color":"gray"}]
function gosh_hub:api/tp
