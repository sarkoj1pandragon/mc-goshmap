function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless dimension minecraft:overworld run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_dimension"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/point/capture
data modify storage gosh_enemy:runtime corner set from storage gosh_enemy:work here
data modify storage gosh_enemy:runtime corner.scene set from storage gosh_enemy:work req.scene
data modify storage gosh_enemy:runtime corner.zone set from storage gosh_enemy:work req.zone
data modify storage gosh_enemy:work out.corner set from storage gosh_enemy:work here.pos
