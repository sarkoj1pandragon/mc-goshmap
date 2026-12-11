# gosh:module/garrison —— 在模块周围放一队守卫（2 放哨兵 + 1 重装），坐标全部相对锚点
# 用法：/function gosh:module/garrison（先 place）
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~-2 ~1 ~-9 run function gosh:chapter1/spawn_raider_sentry
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~2 ~1 ~-9 run function gosh:chapter1/spawn_raider_sentry
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~0 ~1 ~-11 run function gosh:chapter1/spawn_raider_heavy
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"守卫已就位（北门外 3 人）","color":"yellow"}]
