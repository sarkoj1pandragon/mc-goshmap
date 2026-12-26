# 门只在相关路段打开。准备进入、正跨门或尚未完全走出时都保留通路。
execute if score @s gosh.en.leg matches 1 positioned 428.5 1 -31.5 if entity @s[distance=..4] run data modify storage gosh_enemy:work out.doors.east set value 1b
execute if score @s gosh.en.leg matches 7..8 run data modify storage gosh_enemy:work out.doors.secret set value 1b
execute if score @s gosh.en.leg matches 10 run data modify storage gosh_enemy:work out.doors.secret set value 1b
execute if score @s gosh.en.leg matches 9 if data storage gosh_enemy:state bleach{breached:1b} run data modify storage gosh_enemy:work out.doors.secret set value 1b
execute unless data storage gosh_enemy:work req{capture:1b} run return 0
data modify storage gosh_enemy:work out.snapshot.pos set from entity @s Pos
data modify storage gosh_enemy:work out.snapshot.rot set from entity @s Rotation
execute store result storage gosh_enemy:work out.snapshot.leg int 1 run scoreboard players get @s gosh.en.leg
