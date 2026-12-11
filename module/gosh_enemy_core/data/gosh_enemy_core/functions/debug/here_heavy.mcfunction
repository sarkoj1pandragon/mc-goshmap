# gosh_enemy_core:debug/here_heavy —— 在玩家所在位置直接刷一队（4 名重装保安）
execute at @s run function gosh_enemy_core:squad_heavy
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
tellraw @s [{"text":"[gosh] 已刷一队：4 名重装保安","color":"green"}]
