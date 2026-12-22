# 以 1/4 格步长从眼睛向玩家眼睛采样。站立和蹲伏均可命中。
execute unless block ~ ~ ~ #gosh_enemy:sight_clear run return 0
execute positioned ~ ~-1.5 ~ if entity @p[gamemode=!creative,gamemode=!spectator,distance=..0.38] run scoreboard players set #allow gosh.en.tmp 1
scoreboard players remove #steps gosh.en.tmp 1
execute if score #allow gosh.en.tmp matches 0 if score #steps gosh.en.tmp matches 1.. positioned ^ ^ ^0.25 run function gosh_enemy:internal/sight/ray
