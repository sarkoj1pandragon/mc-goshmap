function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless dimension minecraft:overworld run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_dimension"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/point/capture
data modify storage gosh_enemy:work z.trigger_radius set from storage gosh_enemy:work req.trigger_radius
execute store result score #r gosh.en.tmp run data get storage gosh_enemy:work z.trigger_radius 1
execute unless score #r gosh.en.tmp matches 1..512 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_radius"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work z.leash_radius set from storage gosh_enemy:work req.leash_radius
execute store result score #r gosh.en.tmp run data get storage gosh_enemy:work z.leash_radius 1
execute unless score #r gosh.en.tmp matches 1..512 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_radius"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work z.trigger_center set from storage gosh_enemy:work here.pos
data modify storage gosh_enemy:work out.center set from storage gosh_enemy:work here.pos
function gosh_enemy:internal/point/save
