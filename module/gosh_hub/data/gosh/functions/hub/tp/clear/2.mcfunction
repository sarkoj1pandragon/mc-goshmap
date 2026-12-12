kill @e[tag=gosh.warp.2]
execute in minecraft:overworld run kill @e[tag=gosh.warp.2]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.2]
execute in minecraft:the_end run kill @e[tag=gosh.warp.2]
data remove storage gosh_hub:waypoints slot2
tellraw @s [{"text":"已清除传送点 2。","color":"gray"}]
function gosh:hub/tp/menu
