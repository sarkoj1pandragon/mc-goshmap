# gosh_enemy_core:install —— 初始化小队引擎
# 用法：/function gosh_enemy_core:install
scoreboard objectives add gosh.enemy dummy "敌人小队"
scoreboard players set gosh_enemy_engine gosh.enemy 1
function gosh_enemy_core:load
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"敌人小队引擎已启动：每 1 秒扫一次生成点","color":"green"}]
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"测试：/function gosh_enemy_core:debug/place_test_spawns → 在你周围放 5 个生成点","color":"yellow"}]
