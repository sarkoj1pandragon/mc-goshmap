data modify storage gosh_enemy:work unit set from storage gosh_enemy:work queue[0]
function gosh_enemy:internal/identity/check
function gosh_enemy:internal/spawn/shape
execute if data storage gosh_enemy:work fail run function gosh_enemy:internal/error
data remove storage gosh_enemy:work queue[0]
execute if data storage gosh_enemy:work queue[0] run function gosh_enemy:internal/validate/point
