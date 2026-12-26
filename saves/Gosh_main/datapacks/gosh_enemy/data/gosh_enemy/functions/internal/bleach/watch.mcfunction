# 不走 field 的片区失效、归位、目击和警报逻辑。只认本次访问唯一的成员号。
execute store result score #bleachId gosh.en.tmp run data get storage gosh_enemy:state bleach.id
execute unless data storage gosh_enemy:state bleach.id run function gosh_enemy:internal/entity/void
execute unless entity @s[tag=gosh.en.owned] run return 0
execute unless score @s gosh.en.member = #bleachId gosh.en.tmp run function gosh_enemy:internal/entity/void
execute unless entity @s[tag=gosh.en.owned] run return 0
execute unless score @s gosh.en.rev = #combat gosh.en.rev run function gosh_enemy:internal/combat/refresh
execute if score @s gosh.en.leg matches 9.. if entity @s[tag=gosh.en.infiltrate] run effect clear @s minecraft:speed
execute if score @s gosh.en.leg matches 9.. if entity @s[tag=gosh.en.infiltrate] run tag @s remove gosh.en.infiltrate
execute if score @s gosh.en.leg matches 9 unless data storage gosh_enemy:state bleach.hidden run function gosh_enemy:internal/bleach/hidden
execute if score @s gosh.en.leg matches 9 if data storage gosh_enemy:state bleach{breached:1b} run scoreboard players set @s gosh.en.leg 10
execute unless score @s gosh.en.leg matches 13 run return 0
execute if entity @s[tag=gosh.en.hunting] run return 0
data merge entity @s {NoAI:0b}
tag @s add gosh.en.hunting
