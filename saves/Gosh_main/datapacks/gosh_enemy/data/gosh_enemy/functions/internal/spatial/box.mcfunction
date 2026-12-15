execute store result score #lo0 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].min[0]
execute store result score #hi0 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].max[0]
execute store result score #lo1 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].min[1]
execute store result score #hi1 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].max[1]
execute store result score #lo2 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].min[2]
execute store result score #hi2 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].max[2]
execute if score #p0 gosh.en.tmp >= #lo0 gosh.en.tmp if score #p0 gosh.en.tmp < #hi0 gosh.en.tmp if score #p1 gosh.en.tmp >= #lo1 gosh.en.tmp if score #p1 gosh.en.tmp < #hi1 gosh.en.tmp if score #p2 gosh.en.tmp >= #lo2 gosh.en.tmp if score #p2 gosh.en.tmp < #hi2 gosh.en.tmp run scoreboard players set #hit gosh.en.tmp 1
data remove storage gosh_enemy:work boxes[0]
execute if score #hit gosh.en.tmp matches 0 if data storage gosh_enemy:work boxes[0] run function gosh_enemy:internal/spatial/box
