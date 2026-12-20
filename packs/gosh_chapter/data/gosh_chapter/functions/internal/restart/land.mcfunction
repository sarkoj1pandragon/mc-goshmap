# 执行位置由小屋原点确定，传送点和个人重生点使用同一方块。
execute store success score #hub_tp gosh.ch.tmp run tp @s ~0.5 ~ ~0.5 180 0
execute unless score #hub_tp gosh.ch.tmp matches 1 run return 0
execute positioned ~0.5 ~ ~0.5 unless entity @s[distance=..0.25] run return 0
execute store success score #hub_arrived gosh.ch.tmp run spawnpoint @s ~ ~ ~ 180
