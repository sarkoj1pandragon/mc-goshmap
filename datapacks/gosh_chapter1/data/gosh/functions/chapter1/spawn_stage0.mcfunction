# gosh:chapter1/spawn_stage0 —— 检查点 0 的敌军重刷（1.6 用）
# 位置固定在安全屋北门外，和警报增援用同一批坐标，方便对照
execute positioned -2 1 -8 run function gosh:chapter1/spawn_raider_sentry
execute positioned 2 1 -8 run function gosh:chapter1/spawn_raider_sentry
execute positioned 0 1 -8 run function gosh:chapter1/spawn_raider_heavy
