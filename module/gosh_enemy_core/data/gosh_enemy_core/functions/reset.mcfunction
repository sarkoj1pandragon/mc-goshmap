# gosh_enemy_core:reset —— 清掉所有小队（测试 / 重开用），生成点保留
kill @e[type=tacznpcs:npc,tag=gosh.squad]
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 小队已清空（生成点保留）","color":"yellow"}]
