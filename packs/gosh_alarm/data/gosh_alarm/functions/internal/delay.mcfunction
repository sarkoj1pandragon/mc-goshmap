scoreboard players set #delay gosh.al.tmp 100
scoreboard players operation #delayedShot gosh.al.tmp = #shot gosh.al.tmp
scoreboard players set #latched gosh.al.tmp 1
title @s actionbar {"text":"监控离线 · 主仓警报延后 5 秒","color":"gold"}
