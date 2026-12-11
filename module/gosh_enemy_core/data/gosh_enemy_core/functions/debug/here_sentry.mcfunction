# gosh_enemy_core:debug/here_sentry —— 在玩家所在位置直接刷一队（4 名放哨兵）
execute at @s run function gosh_enemy_core:squad_sentry
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 已刷一队：4 名放哨兵","color":"green"}]
