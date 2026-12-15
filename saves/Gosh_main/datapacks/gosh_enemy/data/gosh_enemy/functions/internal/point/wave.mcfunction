function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless data storage gosh_enemy:work req.wave[0] run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_wave"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req.wave[3] run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_wave"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work list set from storage gosh_enemy:work req.wave
data modify storage gosh_enemy:work z.wave set value []
function gosh_enemy:internal/point/slots
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work out.wave set from storage gosh_enemy:work z.wave
function gosh_enemy:internal/point/save
