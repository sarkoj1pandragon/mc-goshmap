# 只推动地面增援。接敌、抵达或超时后彻底交还模组。第三人错开出发。
scoreboard players remove @s gosh.en.order 1
execute if score @s gosh.en.order matches 601.. run return 0
scoreboard players set #engaged gosh.en.tmp 0
execute on target if entity @s[type=minecraft:player,gamemode=!creative,gamemode=!spectator,distance=..24] run scoreboard players set #engaged gosh.en.tmp 1
execute if score #engaged gosh.en.tmp matches 1 run scoreboard players set @s gosh.en.order 0
execute if score @s gosh.en.order matches 0 run return 0
execute unless data entity @s {OnGround:1b} run return 0
execute store result score #wx gosh.en.tmp run data get entity @s Pos[0]
execute store result score #wz gosh.en.tmp run data get entity @s Pos[2]
# 从货车内侧走到纵向空隙，再沿目标横街向内搜索。由实体碰撞处理障碍，不传送。
scoreboard players operation #wayX gosh.en.tmp = @s gosh.en.destX
# 转弯后不再回到入口，即便被击退或发生碰撞。
execute if score #wz gosh.en.tmp <= @s gosh.en.destZ run scoreboard players set @s gosh.en.lane 0
execute unless score @s gosh.en.lane matches 0 run scoreboard players operation #wayX gosh.en.tmp = @s gosh.en.lane
execute if score #wx gosh.en.tmp < #wayX gosh.en.tmp run data merge entity @s {Motion:[0.225d,0d,0d],Rotation:[-90f,0f]}
execute if score #wx gosh.en.tmp > #wayX gosh.en.tmp run data merge entity @s {Motion:[-0.225d,0d,0d],Rotation:[90f,0f]}
execute unless score #wx gosh.en.tmp = #wayX gosh.en.tmp run return 0
execute unless score @s gosh.en.lane matches 0 run data merge entity @s {Motion:[0d,0d,-0.225d],Rotation:[180f,0f]}
execute if score @s gosh.en.lane matches 0 run scoreboard players set @s gosh.en.order 0
