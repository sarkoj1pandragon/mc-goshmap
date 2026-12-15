execute store result score #lo0 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].min[0]
execute store result score #hi0 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].max[0]
execute store result score #lo1 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].min[1]
execute store result score #hi1 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].max[1]
execute store result score #lo2 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].min[2]
execute store result score #hi2 gosh.en.tmp run data get storage gosh_enemy:work boxes[0].max[2]
execute if score #a0 gosh.en.tmp < #hi0 gosh.en.tmp if score #b0 gosh.en.tmp > #lo0 gosh.en.tmp if score #a1 gosh.en.tmp < #hi1 gosh.en.tmp if score #b1 gosh.en.tmp > #lo1 gosh.en.tmp if score #a2 gosh.en.tmp < #hi2 gosh.en.tmp if score #b2 gosh.en.tmp > #lo2 gosh.en.tmp run data modify storage gosh_enemy:work out.conflicts append from storage gosh_enemy:work other
data remove storage gosh_enemy:work boxes[0]
execute if data storage gosh_enemy:work boxes[0] run function gosh_enemy:internal/point/overlap
