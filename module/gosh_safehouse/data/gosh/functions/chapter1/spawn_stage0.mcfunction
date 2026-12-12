# gosh:chapter1/spawn_stage0 —— 检查点 0 的敌军重刷（1.6 用）
# 敌兵已拆到独立模块，这里只负责「在安全屋北门外摆 3 个人」
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~-2 ~1 ~-8 run function gosh_enemy_sentry:spawn
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~2 ~1 ~-8 run function gosh_enemy_sentry:spawn
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~ ~1 ~-8 run function gosh_enemy_heavy:spawn
# 清掉遗留的 gosh.fresh 标签，避免被小队引擎误当成刚刷的新兵
tag @e[tag=gosh.fresh] remove gosh.fresh
