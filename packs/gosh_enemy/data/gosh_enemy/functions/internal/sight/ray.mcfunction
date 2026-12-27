# 以 1/4 格步长从眼睛向玩家眼睛采样。站立和蹲伏均可命中。
# 只放行指定哨位所在一侧的空隙，下一步仍须检查栏杆本体和后方方块。
execute unless block ~ ~ ~ #gosh_enemy:sight_clear unless predicate gosh_enemy:spider_rail unless predicate gosh_enemy:catwalk_rail run return 0
execute positioned ~ ~-1.5 ~ if entity @p[gamemode=!creative,gamemode=!spectator,distance=..0.38] run scoreboard players set #allow gosh.en.tmp 1
scoreboard players remove #steps gosh.en.tmp 1
execute if score #allow gosh.en.tmp matches 0 if score #steps gosh.en.tmp matches 1.. positioned ^ ^ ^0.25 run function gosh_enemy:internal/sight/ray
