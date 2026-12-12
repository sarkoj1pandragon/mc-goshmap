kill @e[tag=gosh.back]
execute in minecraft:overworld run kill @e[tag=gosh.back]
execute in minecraft:the_nether run kill @e[tag=gosh.back]
execute in minecraft:the_end run kill @e[tag=gosh.back]
execute at @s run summon minecraft:marker ~ ~ ~ {Tags:["gosh.back","gosh.protected"]}
data modify storage gosh_hub:waypoints back.dim set from entity @s Dimension
