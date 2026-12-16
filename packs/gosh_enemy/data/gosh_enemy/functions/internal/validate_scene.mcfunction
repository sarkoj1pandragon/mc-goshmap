function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work out.errors set value []
data remove storage gosh_enemy:work req.power_cut
function gosh_enemy:internal/counts
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out.errors append value {reason:"cap_conflict"}
execute if data storage gosh_enemy:work s.zones.main run data modify storage gosh_enemy:work req.zone set value "main"
execute if data storage gosh_enemy:work s.zones.main run function gosh_enemy:internal/validate/zone
execute if data storage gosh_enemy:work s.zones.upper run data modify storage gosh_enemy:work req.zone set value "upper"
execute if data storage gosh_enemy:work s.zones.upper run function gosh_enemy:internal/validate/zone
execute if data storage gosh_enemy:work s.zones.lower run data modify storage gosh_enemy:work req.zone set value "lower"
execute if data storage gosh_enemy:work s.zones.lower run function gosh_enemy:internal/validate/zone
execute if data storage gosh_enemy:work s.zones."1a" run data modify storage gosh_enemy:work req.zone set value "1a"
execute if data storage gosh_enemy:work s.zones."1a" run function gosh_enemy:internal/validate/zone
execute if data storage gosh_enemy:work s.zones."1b" run data modify storage gosh_enemy:work req.zone set value "1b"
execute if data storage gosh_enemy:work s.zones."1b" run function gosh_enemy:internal/validate/zone
data remove storage gosh_enemy:work out.zone
data modify storage gosh_enemy:work list set value []
data modify storage gosh_enemy:work list set from storage gosh_enemy:work s.required_points
data modify storage gosh_enemy:work list append from storage gosh_enemy:work req.required_points[]
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/validate/must
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.ok set value 0b
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work out.errors[0].reason
