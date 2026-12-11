# gosh_enemy_core:debug/here_lt —— 在玩家所在位置直接刷一队（2 小头目 + 2 放哨兵）
execute at @s run function gosh_enemy_core:squad_lt
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 已刷一队：2 小头目 + 2 放哨兵","color":"green"}]
