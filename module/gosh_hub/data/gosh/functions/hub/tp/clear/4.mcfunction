kill @e[tag=gosh.warp.4]
execute in minecraft:overworld run kill @e[tag=gosh.warp.4]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.4]
execute in minecraft:the_end run kill @e[tag=gosh.warp.4]
data remove storage gosh_hub:waypoints slot4
tellraw @s [{"text":"已清除传送点 4。","color":"gray"}]
function gosh:hub/tp/menu
