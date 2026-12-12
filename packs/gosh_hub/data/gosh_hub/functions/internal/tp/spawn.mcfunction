function gosh_hub:internal/tp/save_back
execute in minecraft:overworld at @e[tag=gosh.spawn,limit=1] run tp @s ~ ~ ~ 0 0
execute in minecraft:overworld if entity @e[tag=gosh.spawn] run tellraw @s [{"text":"已回到世界出生点。","color":"green"}]
execute in minecraft:overworld unless entity @e[tag=gosh.spawn] run tellraw @s [{"text":"找不到世界出生点传送标记。","color":"red"}]
