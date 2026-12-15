data modify storage gosh_enemy:work advanced set from storage gosh_enemy:work out
function gosh_enemy:internal/spawn/batch
data modify storage gosh_enemy:work advanced.spawn_result set from storage gosh_enemy:work out
data modify storage gosh_enemy:work out set from storage gosh_enemy:work advanced
