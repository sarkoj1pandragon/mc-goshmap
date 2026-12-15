data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work candidates[0].id
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.id
execute if score #diff gosh.en.tmp matches 0 if data storage gosh_enemy:work unit.actor_id unless data storage gosh_enemy:work candidates[0].actor_id run scoreboard players set #diff gosh.en.tmp 1
execute if score #diff gosh.en.tmp matches 0 if data storage gosh_enemy:work unit.actor_id run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work candidates[0].actor_id
execute if score #diff gosh.en.tmp matches 0 if data storage gosh_enemy:work unit.actor_id run function gosh_enemy:internal/validate/actor
execute if score #diff gosh.en.tmp matches 0 run scoreboard players set #found gosh.en.tmp 1
data remove storage gosh_enemy:work candidates[0]
execute if data storage gosh_enemy:work candidates[0] run function gosh_enemy:internal/validate/find
