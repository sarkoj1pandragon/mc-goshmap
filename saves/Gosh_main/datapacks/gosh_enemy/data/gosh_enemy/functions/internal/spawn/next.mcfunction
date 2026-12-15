data modify storage gosh_enemy:work unit set from storage gosh_enemy:work queue[0]
data remove storage gosh_enemy:work queue[0]
scoreboard players set #diff gosh.en.tmp 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.id
execute if data storage gosh_enemy:work single store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.point_id
execute if score #diff gosh.en.tmp matches 0 run function gosh_enemy:internal/spawn/point
data modify storage gosh_enemy:work z.points append from storage gosh_enemy:work unit
execute if data storage gosh_enemy:work queue[0] run function gosh_enemy:internal/spawn/next
