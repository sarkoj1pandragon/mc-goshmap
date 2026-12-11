# gosh:chapter1/alarm_reset —— 警报复位（灯恢复成海晶灯，等级归零）
scoreboard players set gosh_alarm gosh.alarm 0
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-3 ~5 ~-2 minecraft:sea_lantern
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~ ~5 ~-2 minecraft:sea_lantern
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~3 ~5 ~-2 minecraft:sea_lantern
