execute in minecraft:overworld at @e[tag=gosh.hub.origin,limit=1] run fill ~-12 ~ ~-10 ~12 ~12 ~12 minecraft:air
execute in minecraft:overworld at @e[tag=gosh.hub.origin,limit=1] run fill ~-26 ~ ~12 ~26 ~3 ~21 minecraft:air
kill @e[tag=gosh.hub.entity]
kill @e[tag=gosh.hub.marker]
kill @e[tag=gosh.warp]
kill @e[tag=gosh.back]
data remove storage gosh_hub:waypoints
data remove storage gosh_hub:state installed
data merge storage gosh_hub:state {disabled:1b}
tellraw @s [{"text":"小屋已移除。执行 /function gosh:hub/install 可在当前位置重新安装。","color":"red"}]
