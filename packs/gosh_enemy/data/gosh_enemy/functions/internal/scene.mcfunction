data remove storage gosh_enemy:work s
data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_scene"}
execute if data storage gosh_enemy:work req{scene:"test_a"} run data modify storage gosh_enemy:work s set from storage gosh_enemy:state scenes.test_a
execute if data storage gosh_enemy:work req{scene:"test_b"} run data modify storage gosh_enemy:work s set from storage gosh_enemy:state scenes.test_b
execute if data storage gosh_enemy:work req{scene:"s1"} run data modify storage gosh_enemy:work s set from storage gosh_enemy:state scenes.s1
execute unless data storage gosh_enemy:work s run return 0
execute store result score #scene gosh.en.tmp run data get storage gosh_enemy:work s.code
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:work s.clear_epoch
data modify storage gosh_enemy:work out set value {ok:1b}
function gosh_enemy:internal/info
