data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work list[0].id
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.id
execute if score #diff gosh.en.tmp matches 0 run scoreboard players set #found gosh.en.tmp 1
execute if score #diff gosh.en.tmp matches 0 if data storage gosh_enemy:work {kind:"point"} run data modify storage gosh_enemy:work unit.spawned_round set from storage gosh_enemy:work list[0].spawned_round
execute if score #diff gosh.en.tmp matches 0 run data modify storage gosh_enemy:work edited append from storage gosh_enemy:work unit
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work edited append from storage gosh_enemy:work list[0]
data remove storage gosh_enemy:work list[0]
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/upsert
