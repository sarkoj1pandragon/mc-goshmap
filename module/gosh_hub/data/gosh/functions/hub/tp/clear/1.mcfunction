kill @e[tag=gosh.warp.1]
execute in minecraft:overworld run kill @e[tag=gosh.warp.1]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.1]
execute in minecraft:the_end run kill @e[tag=gosh.warp.1]
data remove storage gosh_hub:waypoints slot1
tellraw @s [{"text":"已清除传送点 1。","color":"gray"}]
function gosh:hub/tp/menu
