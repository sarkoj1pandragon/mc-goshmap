function gosh_enemy:internal/zone
data modify storage gosh_enemy:work queue set from storage gosh_enemy:work z.points
data remove storage gosh_enemy:work queue[{pause:2b}]
execute if data storage gosh_enemy:work queue[0] run function gosh_enemy:internal/validate/point
data modify storage gosh_enemy:work unit set value {}
data remove storage gosh_enemy:work spec
data modify storage gosh_enemy:work fail set value "no_entrance"
execute unless data storage gosh_enemy:work z.entrances[0] run function gosh_enemy:internal/error
data modify storage gosh_enemy:work fail set value "missing_bounds"
execute unless data storage gosh_enemy:work z.bounds[0] run function gosh_enemy:internal/error
data modify storage gosh_enemy:work doors set from storage gosh_enemy:work z.entrances
execute if data storage gosh_enemy:work doors[0] run function gosh_enemy:internal/validate/doors
function gosh_enemy:internal/wave/check
