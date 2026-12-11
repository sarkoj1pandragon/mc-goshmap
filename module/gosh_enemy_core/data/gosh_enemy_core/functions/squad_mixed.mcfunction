# gosh_enemy_core:squad_mixed —— 2 放哨兵 + 1 重装 + 1 小头目（4 人一队，执行位置 = 队伍中心）
# 潜行生成环 = 42 格（队内最远索敌 + 10）
execute positioned ~-2 ~ ~-3 run function gosh_enemy_sentry:spawn
execute positioned ~2 ~ ~-3 run function gosh_enemy_sentry:spawn
execute positioned ~-2 ~ ~2 run function gosh_enemy_heavy:spawn
execute positioned ~2 ~ ~2 run function gosh_enemy_lt:spawn

# 队内所有人打上小队标签（清场/重置/统计用）
tag @e[type=tacznpcs:npc,tag=gosh.fresh,distance=..10,limit=4] add gosh.squad

