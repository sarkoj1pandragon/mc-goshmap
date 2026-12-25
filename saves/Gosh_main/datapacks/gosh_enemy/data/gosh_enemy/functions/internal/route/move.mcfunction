execute unless block ~ ~-1 ~ #gosh_enemy:patrol_floor run return 0
execute if block ~ ~-1 ~ minecraft:iron_trapdoor[open=true] run return 0
execute unless block ~ ~ ~ #gosh_enemy:patrol_clear run return 0
execute unless block ~ ~1 ~ #gosh_enemy:patrol_clear run return 0
tp @s ~ ~ ~ ~ 0
