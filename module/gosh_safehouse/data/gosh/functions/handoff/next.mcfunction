# gosh:handoff/next —— 关卡交接：安全屋清干净后把玩家送到下一场景
# 用法：/function gosh:handoff/next（玩家执行；控制台执行会因 @s 报错）
#   1) 房间里有敌人 → 拒绝并提示剩余数量
#   2) 没敌人 → 调 gosh:handoff/_next_body（stage +1 + 传送到 gosh.next 标记）
execute if entity @e[type=tacznpcs:npc,tag=gosh.hostile,limit=1] run tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"安全屋里还有敌人（","color":"red"},{"selector":"@e[type=tacznpcs:npc,tag=gosh.hostile]","color":"red"},{"text":" 个），先清场再交接","color":"red"}]
execute unless entity @e[type=tacznpcs:npc,tag=gosh.hostile,limit=1] run function gosh:handoff/_next_body
