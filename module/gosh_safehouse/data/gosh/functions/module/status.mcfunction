# gosh:module/status —— 一句话汇报模块状态（锚点 / 警报 / 守卫数）
execute unless entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tellraw @s [{"text":"[gosh] 当前世界还没有模块锚点。站到目标位置跑 /function gosh:module/place","color":"yellow"}]
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tellraw @s [{"text":"[gosh] 锚点已存在（用 F3 看坐标即可对齐），警报 / 阶段见右侧计分板","color":"gray"}]
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tellraw @s [{"text":"[gosh] 守卫：","color":"gray"},{"selector":"@e[type=tacznpcs:npc,tag=gosh.hostile]","color":"white"}]
execute if entity @e[type=tacznpcs:npc,tag=gosh.hostile] run tellraw @s [{"text":"[gosh] 小提示：/function gosh:system/reset_checkpoint 可清场重刷","color":"gray"}]
