data remove storage gosh_enemy:work anchor
execute if score @s gosh.en.scene matches 1 if score @s gosh.en.zone matches 1 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.test_a.zones.main
execute if score @s gosh.en.scene matches 1 if score @s gosh.en.zone matches 2 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.test_a.zones.upper
execute if score @s gosh.en.scene matches 1 if score @s gosh.en.zone matches 3 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.test_a.zones.lower
execute if score @s gosh.en.scene matches 2 if score @s gosh.en.zone matches 1 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.test_b.zones.main
execute if score @s gosh.en.scene matches 2 if score @s gosh.en.zone matches 2 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.test_b.zones.upper
execute if score @s gosh.en.scene matches 2 if score @s gosh.en.zone matches 3 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.test_b.zones.lower
execute if score @s gosh.en.scene matches 3 if score @s gosh.en.zone matches 4 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.s1.zones."1a"
execute if score @s gosh.en.scene matches 3 if score @s gosh.en.zone matches 5 run data modify storage gosh_enemy:work anchor set from storage gosh_enemy:state scenes.s1.zones."1b"
execute unless data storage gosh_enemy:work anchor.trigger_center[2] run return 0
data modify storage gosh_enemy:work center set from storage gosh_enemy:work anchor.trigger_center
execute store result score #radius gosh.en.tmp run data get storage gosh_enemy:work anchor.leash_radius
function gosh_enemy:internal/spatial/distance
execute if score #inside gosh.en.tmp matches 0 run data modify entity @s Pos set from storage gosh_enemy:work center
