# gosh_enemy_core:debug/clear —— 清掉所有小队与所有生成点（回到干净状态）
kill @e[type=tacznpcs:npc,tag=gosh.squad]
kill @e[type=tacznpcs:npc,tag=gosh.hostile]
kill @e[type=minecraft:marker,tag=gosh.spawnpoint]
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 小队与生成点已全部清空","color":"yellow"}]
