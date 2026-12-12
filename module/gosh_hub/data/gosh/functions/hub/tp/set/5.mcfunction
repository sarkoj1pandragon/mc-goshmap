kill @e[tag=gosh.warp.5]
execute in minecraft:overworld run kill @e[tag=gosh.warp.5]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.5]
execute in minecraft:the_end run kill @e[tag=gosh.warp.5]
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["gosh.warp","gosh.warp.5","gosh.protected"]}
data remove storage gosh_hub:waypoints slot5
data modify storage gosh_hub:waypoints slot5.pos set from entity @s Pos
data modify storage gosh_hub:waypoints slot5.dim set from entity @s Dimension
tellraw @s [{"text":"已将当前位置记录为传送点 5。","color":"green"}]
function gosh:hub/tp/menu
