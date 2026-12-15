function gosh_enemy:internal/open
execute if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/scene
execute if data storage gosh_enemy:work out{ok:1b} run function gosh_enemy:internal/zone
execute if data storage gosh_enemy:work out{ok:1b} run function gosh_enemy:internal/ui/point_edit
data modify storage gosh_protocol:call result set from storage gosh_enemy:work out
