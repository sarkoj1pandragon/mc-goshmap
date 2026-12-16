data remove storage gosh_enemy:work match
execute if score @s gosh.en.scene matches 1 run data modify storage gosh_enemy:work scan set from storage gosh_enemy:state scenes.test_a.members
execute if score @s gosh.en.scene matches 2 run data modify storage gosh_enemy:work scan set from storage gosh_enemy:state scenes.test_b.members
execute if score @s gosh.en.scene matches 3 run data modify storage gosh_enemy:work scan set from storage gosh_enemy:state scenes.s1.members
data modify storage gosh_enemy:work kept set value []
execute if data storage gosh_enemy:work scan[0] run function gosh_enemy:internal/entity/member
execute if score @s gosh.en.scene matches 1 if data storage gosh_enemy:work match run data modify storage gosh_enemy:state scenes.test_a.members set from storage gosh_enemy:work kept
execute if score @s gosh.en.scene matches 2 if data storage gosh_enemy:work match run data modify storage gosh_enemy:state scenes.test_b.members set from storage gosh_enemy:work kept
execute if score @s gosh.en.scene matches 3 if data storage gosh_enemy:work match run data modify storage gosh_enemy:state scenes.s1.members set from storage gosh_enemy:work kept
execute if data storage gosh_enemy:work match{source:"point"} if data storage gosh_enemy:work match.actor_id run function gosh_enemy:internal/entity/notify
