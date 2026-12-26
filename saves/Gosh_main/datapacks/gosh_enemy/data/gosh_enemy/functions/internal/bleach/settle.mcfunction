# 到达暗室后同时结束迅捷和最高基础移速。保留发光等其他效果。
effect clear @s minecraft:speed
tag @s remove gosh.en.infiltrate
# 旧版成员没有生成时的速度记录，按本局 RS-09 配置恢复。
execute store result score #bleachBase gosh.en.tmp run data get storage gosh_enemy:runtime actors.RS-09.speed 100000
execute if data storage gosh_enemy:state tuning.actor_overrides.RS-09.speed store result score #bleachBase gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-09.speed 100000
execute if data storage gosh_enemy:state bleach.base_speed store result score #bleachBase gosh.en.tmp run data get storage gosh_enemy:state bleach.base_speed
execute unless score #bleachBase gosh.en.tmp matches 1..102400 run return 0
# 与 difficulty/apply 一样按百分比四舍五入，只处理速度，不再缩放生命。
scoreboard players set #bleachPct gosh.en.tmp 100
execute if data storage gosh_enemy:runtime difficulty.speed_pct store result score #bleachPct gosh.en.tmp run data get storage gosh_enemy:runtime difficulty.speed_pct
scoreboard players set #hundred gosh.en.tmp 100
scoreboard players operation #bleachBase gosh.en.tmp *= #bleachPct gosh.en.tmp
scoreboard players add #bleachBase gosh.en.tmp 50
scoreboard players operation #bleachBase gosh.en.tmp /= #hundred gosh.en.tmp
execute unless score @s gosh.en.speed = #bleachBase gosh.en.tmp store result entity @s Attributes[{Name:"minecraft:generic.movement_speed"}].Base double 0.00001 run scoreboard players get #bleachBase gosh.en.tmp
scoreboard players operation @s gosh.en.speed = #bleachBase gosh.en.tmp
data modify storage gosh_enemy:state bleach.settled set value 1b
