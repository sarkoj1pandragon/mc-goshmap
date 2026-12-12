kill @e[tag=gosh.warp.4]
execute in minecraft:overworld run kill @e[tag=gosh.warp.4]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.4]
execute in minecraft:the_end run kill @e[tag=gosh.warp.4]
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["gosh.warp","gosh.warp.4","gosh.protected"]}
data remove storage gosh_hub:waypoints slot4
data modify storage gosh_hub:waypoints slot4.pos set from entity @s Pos
data modify storage gosh_hub:waypoints slot4.dim set from entity @s Dimension
tellraw @s [{"text":"已将当前位置记录为传送点 4。","color":"green"}]
function gosh:hub/tp/menu
