scoreboard players set #target gosh.en.tmp 0
execute if data storage gosh_enemy:work req.round run execute store result score #target gosh.en.tmp run data get storage gosh_enemy:work req.round 1
execute unless score #target gosh.en.tmp matches 1.. run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_round"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work cmp int 1 run scoreboard players get #target gosh.en.tmp
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.round
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_round"}
