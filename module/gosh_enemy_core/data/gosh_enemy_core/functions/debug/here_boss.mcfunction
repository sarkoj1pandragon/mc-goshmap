# gosh_enemy_core:debug/here_boss —— 在玩家所在位置直接刷一队（1 西装接头人 + 3 放哨兵）
execute at @s run function gosh_enemy_core:squad_boss
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 已刷一队：1 西装接头人 + 3 放哨兵","color":"green"}]
