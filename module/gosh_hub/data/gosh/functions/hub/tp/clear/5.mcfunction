kill @e[tag=gosh.warp.5]
execute in minecraft:overworld run kill @e[tag=gosh.warp.5]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.5]
execute in minecraft:the_end run kill @e[tag=gosh.warp.5]
data remove storage gosh_hub:waypoints slot5
tellraw @s [{"text":"已清除传送点 5。","color":"gray"}]
function gosh:hub/tp/menu
