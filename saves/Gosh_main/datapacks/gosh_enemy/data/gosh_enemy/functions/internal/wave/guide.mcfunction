# 只对游走成员给一小步初始水平运动，实际寻路交给模组。
tp @s ~ ~ ~ facing entity @p[distance=..128] feet
execute unless data storage gosh_enemy:work unit{post:"roam"} run return 0
execute store result score #origin0 gosh.en.tmp run data get entity @s Pos[0] 64
execute store result score #origin2 gosh.en.tmp run data get entity @s Pos[2] 64
execute facing entity @p[distance=..128] feet rotated ~ 0 positioned ^ ^ ^0.1875 summon minecraft:marker run function gosh_enemy:internal/wave/vector
execute store result entity @s Motion[0] double 0.015625 run scoreboard players get #delta0 gosh.en.tmp
execute store result entity @s Motion[2] double 0.015625 run scoreboard players get #delta2 gosh.en.tmp
