# gosh_enemy_core:debug/here_mixed —— 在玩家所在位置直接刷一队（2 放哨兵 + 1 重装 + 1 小头目）
execute at @s run function gosh_enemy_core:squad_mixed
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 已刷一队：2 放哨兵 + 1 重装 + 1 小头目","color":"green"}]
