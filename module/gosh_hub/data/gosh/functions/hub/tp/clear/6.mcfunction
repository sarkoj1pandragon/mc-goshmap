kill @e[tag=gosh.warp.6]
execute in minecraft:overworld run kill @e[tag=gosh.warp.6]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.6]
execute in minecraft:the_end run kill @e[tag=gosh.warp.6]
data remove storage gosh_hub:waypoints slot6
tellraw @s [{"text":"已清除传送点 6。","color":"gray"}]
function gosh:hub/tp/menu
