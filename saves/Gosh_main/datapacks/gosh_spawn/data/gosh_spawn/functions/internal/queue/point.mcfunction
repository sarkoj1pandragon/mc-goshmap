data modify storage gosh_spawn:work point set from storage gosh_spawn:work points[0]
data remove storage gosh_spawn:work points[0]
execute store result score #size gosh.sp.tmp run data get storage gosh_spawn:work point.count 1
scoreboard players set #index gosh.sp.tmp 1
execute if score #size gosh.sp.tmp matches 1..32 run function gosh_spawn:internal/queue/member
execute if data storage gosh_spawn:work points[0] run function gosh_spawn:internal/queue/point
