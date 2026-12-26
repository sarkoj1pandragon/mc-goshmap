# 以 1/4 格步长从眼睛向玩家眼睛采样。站立和蹲伏均可命中。
# 仅 RS-06 可以越过本岗栏杆的上沿。栏杆中心占 Z 的 7/16～9/16，北侧上方的空隙仍要继续检测后方方块。
execute unless block ~ ~ ~ #gosh_enemy:sight_clear unless predicate gosh_enemy:spider_rail run return 0
execute positioned ~ ~-1.5 ~ if entity @p[gamemode=!creative,gamemode=!spectator,distance=..0.38] run scoreboard players set #allow gosh.en.tmp 1
scoreboard players remove #steps gosh.en.tmp 1
execute if score #allow gosh.en.tmp matches 0 if score #steps gosh.en.tmp matches 1.. positioned ^ ^ ^0.25 run function gosh_enemy:internal/sight/ray
