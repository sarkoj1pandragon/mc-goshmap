execute in minecraft:overworld at @e[tag=gosh.safehouse.spawn,limit=1] run tp @s ~ ~ ~ 180 0
execute in minecraft:overworld unless entity @e[tag=gosh.safehouse.spawn] run tellraw @s [{"text":"[GOSH 安全屋] 尚未建造安全屋，请先执行 /function gosh_safehouse:api/install_origin。","color":"red"}]
