data modify storage gosh_enemy:work unit set from storage gosh_enemy:work doors[0]
data remove storage gosh_enemy:work doors[0]
data remove storage gosh_enemy:work fail
execute unless data storage gosh_enemy:work unit.id run data modify storage gosh_enemy:work fail set value "invalid_entrance"
execute unless data storage gosh_enemy:work unit.pos[2] run data modify storage gosh_enemy:work fail set value "invalid_position"
execute if data storage gosh_enemy:work unit.pos[3] run data modify storage gosh_enemy:work fail set value "invalid_position"
execute if data storage gosh_enemy:work fail run function gosh_enemy:internal/error
execute if data storage gosh_enemy:work doors[0] run function gosh_enemy:internal/validate/doors
