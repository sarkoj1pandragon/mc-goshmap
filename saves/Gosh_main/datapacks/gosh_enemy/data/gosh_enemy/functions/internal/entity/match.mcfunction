execute if data storage gosh_enemy:work {fact:"death"} run data modify storage gosh_enemy:work match set from storage gosh_enemy:work scan[0]
execute if data storage gosh_enemy:work {fact:"death"} run return 0
tag @s add gosh.en.half
execute unless data storage gosh_enemy:work scan[0].half_hp run data modify storage gosh_enemy:work match set from storage gosh_enemy:work scan[0]
data modify storage gosh_enemy:work scan[0].half_hp set value 1b
data modify storage gosh_enemy:work kept append from storage gosh_enemy:work scan[0]
