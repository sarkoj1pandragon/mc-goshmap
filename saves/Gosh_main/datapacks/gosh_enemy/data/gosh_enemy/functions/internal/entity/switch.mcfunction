# 沿北门出入，经变压器西侧通道绕到东墙外。只由未接敌的巡逻电工执行。
scoreboard players set #turn gosh.en.tmp 2
scoreboard players set #end gosh.en.tmp 10
execute if score #leg gosh.en.tmp matches 3 positioned 360.5 0 -4.5 run function gosh_enemy:internal/route/step
# 进出门时逐步检查，玩家在途中关门也能再次打开。
execute if score #leg gosh.en.tmp matches 4 positioned 360.5 0 -5.5 if entity @s[distance=..2.1] run function gosh_enemy:internal/entity/switch_door
execute if score #leg gosh.en.tmp matches 9 positioned 360.5 0 -5.5 if entity @s[distance=..2.1] run function gosh_enemy:internal/entity/switch_door
execute if score #leg gosh.en.tmp matches 4 positioned 360.5 0 -7.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned 366.5 0 -7.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 6 positioned 366.5 0 -1.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 6 if score @s gosh.en.leg matches 7 run tp @s ~ ~ ~ 90 0
# 等章节确认满 20 秒并复电。若被撞离开关，重新靠近。
execute if score #leg gosh.en.tmp matches 7 if score #grid gosh.en.tmp matches 1 positioned 366.5 0 -1.5 unless entity @s[distance=..0.45] run scoreboard players set @s gosh.en.leg 6
execute if score #leg gosh.en.tmp matches 7 if score #grid gosh.en.tmp matches 1 run return 0
execute if score #leg gosh.en.tmp matches 7 positioned 366.5 0 -7.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 8 positioned 360.5 0 -7.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 9 positioned 360.5 0 -4.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 10 positioned 360.5 0 -1.5 run function gosh_enemy:internal/route/step
