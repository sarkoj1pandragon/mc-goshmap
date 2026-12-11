# gosh:chapter1/spawn_stage0 —— 检查点 0 的敌军重刷（1.6 用）
# 位置固定在安全屋北门外，和警报增援用同一批坐标，方便对照
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~-2 ~1 ~-8 run function gosh:chapter1/spawn_raider_sentry
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~2 ~1 ~-8 run function gosh:chapter1/spawn_raider_sentry
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~ ~1 ~-8 run function gosh:chapter1/spawn_raider_heavy
