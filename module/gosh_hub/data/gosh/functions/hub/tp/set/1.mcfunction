kill @e[tag=gosh.warp.1]
execute in minecraft:overworld run kill @e[tag=gosh.warp.1]
execute in minecraft:the_nether run kill @e[tag=gosh.warp.1]
execute in minecraft:the_end run kill @e[tag=gosh.warp.1]
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["gosh.warp","gosh.warp.1","gosh.protected"]}
data remove storage gosh_hub:waypoints slot1
data modify storage gosh_hub:waypoints slot1.pos set from entity @s Pos
data modify storage gosh_hub:waypoints slot1.dim set from entity @s Dimension
tellraw @s [{"text":"已将当前位置记录为传送点 1。","color":"green"}]
function gosh:hub/tp/menu
