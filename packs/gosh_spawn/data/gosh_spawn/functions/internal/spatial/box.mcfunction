execute store result score #lo0 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].min[0]
execute store result score #hi0 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].max[0]
execute store result score #lo1 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].min[1]
execute store result score #hi1 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].max[1]
execute store result score #lo2 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].min[2]
execute store result score #hi2 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].max[2]
execute if score #p0 gosh.sp.tmp >= #lo0 gosh.sp.tmp if score #p0 gosh.sp.tmp < #hi0 gosh.sp.tmp if score #p1 gosh.sp.tmp >= #lo1 gosh.sp.tmp if score #p1 gosh.sp.tmp < #hi1 gosh.sp.tmp if score #p2 gosh.sp.tmp >= #lo2 gosh.sp.tmp if score #p2 gosh.sp.tmp < #hi2 gosh.sp.tmp run scoreboard players set #hit gosh.sp.tmp 1
data remove storage gosh_spawn:work boxes[0]
execute if score #hit gosh.sp.tmp matches 0 if data storage gosh_spawn:work boxes[0] run function gosh_spawn:internal/spatial/box
