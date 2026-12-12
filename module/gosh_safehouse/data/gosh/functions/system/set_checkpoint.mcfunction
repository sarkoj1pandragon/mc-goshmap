# gosh:system/set_checkpoint —— 把玩家当前位置设为检查点
# 用法：站到想回来的位置（默认是安全屋内），/function gosh:system/set_checkpoint
# 之后阵亡/重置统一回这里；没设过就回安全屋锚点门口。
execute if entity @e[type=minecraft:marker,tag=gosh.checkpoint] run kill @e[type=minecraft:marker,tag=gosh.checkpoint]
summon minecraft:marker ~ ~ ~ {Tags:["gosh.checkpoint"]}
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"检查点已设在此处（重置/阵亡回档会回到这里）","color":"green"}]
