# 活增援只计人数。成员号由 Enemy 分配，跨地块和重登稳定。
scoreboard players add #eyeLive gosh.en.tmp 1
execute unless entity @s[tag=gosh.en.actor,tag=!gosh.en.wave] run return 0
execute unless score @s gosh.en.eyeTick = #eyeNow gosh.en.tmp run function gosh_enemy:internal/sight/sample
data modify storage gosh_enemy:work eye set value {limit:40}
execute if score @s gosh.en.kind matches 5 run data modify storage gosh_enemy:work eye.limit set value 30
execute if score @s gosh.en.kind matches 6 run data modify storage gosh_enemy:work eye.limit set value 60
execute store result storage gosh_enemy:work eye.id int 1 run scoreboard players get @s gosh.en.member
execute store result storage gosh_enemy:work eye.seen byte 1 run scoreboard players get @s gosh.en.eye
data modify storage gosh_enemy:work out.observers append from storage gosh_enemy:work eye
