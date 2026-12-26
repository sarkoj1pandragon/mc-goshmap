execute if data storage gosh_enemy:state bleach.tickets run function gosh_enemy:internal/bleach/release
execute as @e[type=tacznpcs:npc,tag=gosh.en.bleach,tag=gosh.en.owned] at @s run function gosh_enemy:internal/entity/void
data remove storage gosh_enemy:state bleach
data modify storage gosh_enemy:work out set value {ok:1b,doors:{}}
