# 1A 增援沿车道前进，其余波次保留原来的入场方式。
execute if data storage gosh_enemy:work s.context{scene:"s1",zone:"1a"} run function gosh_enemy:internal/wave/dispatch
execute if score @s gosh.en.order matches 1.. run return 0
tp @s ~ ~ ~ facing entity @p[distance=..128] feet
execute unless data storage gosh_enemy:work unit{post:"roam"} run return 0
execute store result score #origin0 gosh.en.tmp run data get entity @s Pos[0] 64
execute store result score #origin2 gosh.en.tmp run data get entity @s Pos[2] 64
execute facing entity @p[distance=..128] feet rotated ~ 0 positioned ^ ^ ^0.1875 summon minecraft:marker run function gosh_enemy:internal/wave/vector
execute store result entity @s Motion[0] double 0.015625 run scoreboard players get #delta0 gosh.en.tmp
execute store result entity @s Motion[2] double 0.015625 run scoreboard players get #delta2 gosh.en.tmp
