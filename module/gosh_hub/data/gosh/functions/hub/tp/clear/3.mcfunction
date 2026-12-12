kill @e[tag=gosh.warp.3]
execute in minecraft:overworld run kill @e[tag=gosh.warp.3]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.3]
execute in minecraft:the_end run kill @e[tag=gosh.warp.3]
data remove storage gosh_hub:waypoints slot3
tellraw @s [{"text":"已清除传送点 3。","color":"gray"}]
function gosh:hub/tp/menu
