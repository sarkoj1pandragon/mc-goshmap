function gosh_enemy:internal/field/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work z set value {wave:[],entrances:[]}
data modify storage gosh_enemy:work z.entrances set from storage gosh_enemy:work req.entrances
data modify storage gosh_enemy:work z.wave set from storage gosh_enemy:work req.wave
function gosh_enemy:internal/wave/request
execute if data storage gosh_enemy:work out{zone_alerted:1b} run data modify storage gosh_enemy:state field.alerted set value 1b
