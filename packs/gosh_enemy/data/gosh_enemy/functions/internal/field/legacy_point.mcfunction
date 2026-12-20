scoreboard players set #used gosh.en.tmp 0
execute if data storage gosh_enemy:work legacy[0].spawned_round store result score #used gosh.en.tmp run data get storage gosh_enemy:work legacy[0].spawned_round
data modify storage gosh_enemy:work key set value {slot:1,required:0b}
data modify storage gosh_enemy:work key.id set from storage gosh_enemy:work legacy[0].id
data modify storage gosh_enemy:work key.required set from storage gosh_enemy:work legacy[0].required
execute if score #used gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work s.consumed append from storage gosh_enemy:work key
data remove storage gosh_enemy:work legacy[0]
execute if data storage gosh_enemy:work legacy[0] run function gosh_enemy:internal/field/legacy_point
