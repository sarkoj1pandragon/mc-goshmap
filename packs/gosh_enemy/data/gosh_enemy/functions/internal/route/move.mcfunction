execute unless block ~ ~-1 ~ #gosh_enemy:patrol_floor run return 0
execute if block ~ ~-1 ~ minecraft:iron_trapdoor[open=true] run return 0
# 出入配电房只放行已打开的云杉门，保留其他路线的原通行检查。
execute if entity @s[tag=gosh.en.sparky] if block ~ ~ ~ minecraft:spruce_door[half=lower,open=true] if block ~ ~1 ~ minecraft:spruce_door[half=upper,open=true] run tp @s ~ ~ ~ ~ 0
execute unless block ~ ~ ~ #gosh_enemy:patrol_clear run return 0
execute unless block ~ ~1 ~ #gosh_enemy:patrol_clear run return 0
tp @s ~ ~ ~ ~ 0
