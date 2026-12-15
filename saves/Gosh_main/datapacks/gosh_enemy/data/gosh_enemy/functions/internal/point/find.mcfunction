data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work list[0].id
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.id
execute if score #diff gosh.en.tmp matches 0 run scoreboard players set #found gosh.en.tmp 1
data remove storage gosh_enemy:work list[0]
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/find
