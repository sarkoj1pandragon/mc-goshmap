# gosh:handoff/next —— 关卡交接：安全屋打完后送玩家去下一场景
# 用法：/function gosh:handoff/next
#   1) 章节 stage +1（存 gosh:state）
#   2) 如果地图上放了 minecraft:marker，Tags:["gosh.next"]，就把玩家送过去
# 布点：/summon minecraft:marker ~ ~ ~ {Tags:["gosh.next"]}
execute store result score #gosh_h gosh.handoff run data get storage gosh:state stage
scoreboard players add #gosh_h gosh.handoff 1
execute store result storage gosh:state stage int 1 run scoreboard players get #gosh_h gosh.handoff
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"关卡交接完成 → 进入下一场景","color":"green"}]
execute if entity @e[type=minecraft:marker,tag=gosh.next,limit=1] at @e[type=minecraft:marker,tag=gosh.next,limit=1] run tp @s ~ ~ ~
