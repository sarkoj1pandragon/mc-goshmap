# gosh_enemy_core:debug/place_test_spawns —— 在玩家四周放 5 个测试生成点
# 距离就取「环宽下限」，所以放完立刻会刷（方便看效果）；正式布点请用地形坐标。
execute at @s run summon minecraft:marker ~36 ~ ~-2 {Tags:["gosh.spawnpoint","gosh.pt1","gosh.team_sentry","gosh.ring36"]}
execute at @s run summon minecraft:marker ~-36 ~ ~2 {Tags:["gosh.spawnpoint","gosh.pt2","gosh.team_heavy","gosh.ring38"]}
execute at @s run summon minecraft:marker ~42 ~1 ~-2 {Tags:["gosh.spawnpoint","gosh.pt3","gosh.team_lt","gosh.ring42"]}
execute at @s run summon minecraft:marker ~-34 ~ ~2 {Tags:["gosh.spawnpoint","gosh.pt4","gosh.team_boss","gosh.ring34"]}
execute at @s run summon minecraft:marker ~ ~ ~42 {Tags:["gosh.spawnpoint","gosh.pt5","gosh.team_mixed","gosh.ring42"]}
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"5 个测试生成点已放置（1 秒内各刷一队 4 人）","color":"green"}]
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"清场：/function gosh_enemy_core:debug/clear；看状态：/function gosh_enemy_core:status","color":"yellow"}]
