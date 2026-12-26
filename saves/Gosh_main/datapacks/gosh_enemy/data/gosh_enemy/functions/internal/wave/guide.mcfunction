# 正式增援通过初始化校验后再寻路。白盒仍然只在入场时引导一步。
execute if data storage gosh_enemy:work s{code:3} run function gosh_enemy:internal/wave/dispatch
execute if data storage gosh_enemy:work s{code:3} run return 0
tp @s ~ ~ ~ facing entity @p[distance=..128] feet
execute unless data storage gosh_enemy:work unit{post:"roam"} run return 0
execute store result score #origin0 gosh.en.tmp run data get entity @s Pos[0] 64
execute store result score #origin2 gosh.en.tmp run data get entity @s Pos[2] 64
execute facing entity @p[distance=..128] feet rotated ~ 0 positioned ^ ^ ^0.1875 summon minecraft:marker run function gosh_enemy:internal/wave/vector
execute store result entity @s Motion[0] double 0.015625 run scoreboard players get #delta0 gosh.en.tmp
execute store result entity @s Motion[2] double 0.015625 run scoreboard players get #delta2 gosh.en.tmp
