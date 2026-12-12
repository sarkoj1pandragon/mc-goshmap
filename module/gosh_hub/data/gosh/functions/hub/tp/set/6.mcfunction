kill @e[tag=gosh.warp.6]
execute in minecraft:overworld run kill @e[tag=gosh.warp.6]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.6]
execute in minecraft:the_end run kill @e[tag=gosh.warp.6]
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["gosh.warp","gosh.warp.6","gosh.protected"]}
data remove storage gosh_hub:waypoints slot6
data modify storage gosh_hub:waypoints slot6.pos set from entity @s Pos
data modify storage gosh_hub:waypoints slot6.dim set from entity @s Dimension
tellraw @s [{"text":"已将当前位置记录为传送点 6。","color":"green"}]
function gosh:hub/tp/menu
