data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work list[0].id
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.id
execute if score #diff gosh.en.tmp matches 0 run data modify storage gosh_enemy:work selected set from storage gosh_enemy:work list[0]
data remove storage gosh_enemy:work list[0]
execute unless data storage gosh_enemy:work selected if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/ui/point_find
