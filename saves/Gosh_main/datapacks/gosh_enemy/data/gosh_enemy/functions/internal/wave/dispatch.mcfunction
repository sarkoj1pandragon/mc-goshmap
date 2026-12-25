# 记下报警时的位置。以后不隔墙追踪玩家，沿最接近事发地的横街搜索。
execute unless entity @p[gamemode=!creative,gamemode=!spectator,distance=..128] run return 0
execute store result score @s gosh.en.destX run data get entity @p[gamemode=!creative,gamemode=!spectator,distance=..128] Pos[0]
execute store result score @s gosh.en.destZ run data get entity @p[gamemode=!creative,gamemode=!spectator,distance=..128] Pos[2]
execute if score @s gosh.en.destZ matches -398.. run scoreboard players set @s gosh.en.destZ -392
execute if score @s gosh.en.destZ matches -406..-399 run scoreboard players set @s gosh.en.destZ -400
execute if score @s gosh.en.destZ matches ..-407 run scoreboard players set @s gosh.en.destZ -414
scoreboard players set @s gosh.en.lane 42
execute if data storage gosh_enemy:work member{entrance_id:"west"} run scoreboard players set @s gosh.en.lane -46
# 双管兵错开枪线，走相邻的车道。
execute if data storage gosh_enemy:work member{entrance_id:"west_flank"} run scoreboard players set @s gosh.en.lane -43
execute if score @s gosh.en.lane matches -43 if score @s gosh.en.destZ matches -392 run scoreboard players set @s gosh.en.destZ -388
execute if score @s gosh.en.lane matches -43 if score @s gosh.en.destZ matches -400 run scoreboard players set @s gosh.en.destZ -399
execute if score @s gosh.en.lane matches -43 if score @s gosh.en.destZ matches -414 run scoreboard players set @s gosh.en.destZ -412
execute if score @s gosh.en.destZ matches -392.. run scoreboard players set @s gosh.en.lane 0
scoreboard players set @s gosh.en.order 600
execute if data storage gosh_enemy:work member{wave_slot:3} run scoreboard players add @s gosh.en.order 18
