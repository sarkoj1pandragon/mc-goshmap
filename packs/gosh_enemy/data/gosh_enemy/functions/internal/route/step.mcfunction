# 目标处朝向本人，再反向沿水平推进。这里不移动正在交火的成员，也不越过墙壁和断层。
execute unless entity @s[distance=..0.125] facing entity @s feet rotated ~180 0 positioned as @s positioned ^ ^ ^0.1 run function gosh_enemy:internal/route/move
execute unless entity @s[distance=..0.125] run return 0
execute unless block ~ ~-1 ~ #gosh_enemy:patrol_floor run return 0
execute if block ~ ~-1 ~ minecraft:iron_trapdoor[open=true] run return 0
execute unless block ~ ~ ~ #gosh_enemy:patrol_clear run return 0
execute unless block ~ ~1 ~ #gosh_enemy:patrol_clear run return 0
tp @s ~ ~ ~
scoreboard players operation @s gosh.en.rest = #turn gosh.en.tmp
scoreboard players add @s gosh.en.leg 1
execute if score #leg gosh.en.tmp = #end gosh.en.tmp run scoreboard players add @s gosh.en.lap 1
execute if score #leg gosh.en.tmp = #end gosh.en.tmp run scoreboard players set @s gosh.en.leg 1
