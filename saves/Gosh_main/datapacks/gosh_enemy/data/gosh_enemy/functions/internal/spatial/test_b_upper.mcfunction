data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_b.zones.upper.bounds
scoreboard players set #hit gosh.en.tmp 0
function gosh_enemy:internal/spatial/box
execute if score #hit gosh.en.tmp matches 0 run return 0
scoreboard players add #hits gosh.en.tmp 1
scoreboard players set #edge gosh.en.tmp 5
data modify storage gosh_enemy:work req set value {scene:"test_b",zone:"upper"}
data modify storage gosh_enemy:work center set from storage gosh_enemy:state scenes.test_b.zones.upper.trigger_center
execute store result score #radius gosh.en.tmp run data get storage gosh_enemy:state scenes.test_b.zones.upper.trigger_radius
