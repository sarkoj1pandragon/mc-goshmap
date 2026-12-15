execute store result score #used gosh.en.tmp run data get storage gosh_enemy:work list[0].spawned_round
execute if score #used gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"used_point"}
data remove storage gosh_enemy:work list[0]
execute if data storage gosh_enemy:work list[0] if data storage gosh_enemy:work out{ok:1b} run function gosh_enemy:internal/test/check_unused
