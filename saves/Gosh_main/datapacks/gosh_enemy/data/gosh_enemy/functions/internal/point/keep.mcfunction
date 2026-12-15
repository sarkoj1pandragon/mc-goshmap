execute store result score #used gosh.en.tmp run data get storage gosh_enemy:work list[0].spawned_round
execute if score #used gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work z.points append from storage gosh_enemy:work list[0]
data remove storage gosh_enemy:work list[0]
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/keep
