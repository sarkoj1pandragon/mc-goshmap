# 校验三个属性的实际基础值，防止不存在的属性路径导致部分初始化。
scoreboard players set #verified gosh.en.tmp 0
execute unless data entity @s CustomName run return 0
execute unless data entity @s UUID run return 0
execute store result score #range gosh.en.tmp run data get storage gosh_enemy:work follow 1000
scoreboard players set #move gosh.en.tmp 0
execute if data storage gosh_enemy:work unit{post:"roam"} run scoreboard players operation #move gosh.en.tmp = #speed gosh.en.tmp
execute unless data entity @s Attributes[{Name:"minecraft:generic.max_health"}].Base run return 0
execute store result score #value gosh.en.tmp run data get entity @s Attributes[{Name:"minecraft:generic.max_health"}].Base 1000
scoreboard players operation #value gosh.en.tmp -= #hp gosh.en.tmp
execute unless score #value gosh.en.tmp matches -1..1 run return 0
execute unless data entity @s Attributes[{Name:"minecraft:generic.movement_speed"}].Base run return 0
execute store result score #value gosh.en.tmp run data get entity @s Attributes[{Name:"minecraft:generic.movement_speed"}].Base 100000
scoreboard players operation #value gosh.en.tmp -= #move gosh.en.tmp
execute unless score #value gosh.en.tmp matches -1..1 run return 0
execute unless data entity @s Attributes[{Name:"minecraft:generic.follow_range"}].Base run return 0
execute store result score #value gosh.en.tmp run data get entity @s Attributes[{Name:"minecraft:generic.follow_range"}].Base 1000
scoreboard players operation #value gosh.en.tmp -= #range gosh.en.tmp
execute unless score #value gosh.en.tmp matches -1..1 run return 0
scoreboard players set #verified gosh.en.tmp 1
