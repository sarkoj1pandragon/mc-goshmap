# gosh:module/remove —— 移除模块的「活动部分」（锚点 + 守卫 + 掉落物），不动方块
# 想彻底拆房：/fill 手动清，或用结构方块/存档备份
kill @e[type=minecraft:marker,tag=gosh.anchor]
kill @e[type=tacznpcs:npc,tag=gosh.hostile]
kill @e[type=item,distance=..48]
scoreboard players set gosh_alarm gosh.alarm 0
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"模块已停用：锚点/守卫/掉落物已清，方块保留","color":"yellow"}]
