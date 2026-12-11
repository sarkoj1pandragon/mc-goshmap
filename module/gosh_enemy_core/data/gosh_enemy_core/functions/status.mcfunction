# gosh_enemy_core:status —— 看一眼引擎状态
tellraw @s [{"text":"[gosh] 生成点：","color":"gray"},{"selector":"@e[type=minecraft:marker,tag=gosh.spawnpoint]","color":"white"}]
tellraw @s [{"text":"[gosh] 存活敌人：","color":"gray"},{"selector":"@e[type=tacznpcs:npc,tag=gosh.squad]","color":"white"}]
tellraw @s [{"text":"[gosh] 提示：/function gosh_enemy_core:debug/place_test_spawns 放 5 个测试生成点","color":"gray"}]
