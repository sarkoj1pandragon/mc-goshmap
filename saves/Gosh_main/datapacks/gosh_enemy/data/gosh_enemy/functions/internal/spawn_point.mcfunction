function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless data storage gosh_enemy:work req.point_id run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_point"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work single set value 1b
function gosh_enemy:internal/spawn/batch
data remove storage gosh_enemy:work single
