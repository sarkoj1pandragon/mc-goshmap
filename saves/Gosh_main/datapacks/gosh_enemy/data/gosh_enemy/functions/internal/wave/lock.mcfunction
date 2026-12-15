data modify storage gosh_enemy:work s.reinforced_round set from storage gosh_enemy:work s.active_round
execute if data storage gosh_enemy:work req{power_cut:1b} run data modify storage gosh_enemy:work s.power_cut_round set from storage gosh_enemy:work s.active_round
data modify storage gosh_enemy:work out.reinforced set value 1b
function gosh_enemy:internal/commit
