data modify storage gosh_loadout:runtime stage_ok set value 0b
data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_loadout:query_stage
execute if data storage gosh_protocol:call result{ok:1b,stage:0} run data modify storage gosh_loadout:runtime stage_ok set value 1b
execute if data storage gosh_protocol:call result{ok:0b,reason:"not_started"} run data modify storage gosh_loadout:runtime stage_ok set value 1b
execute if data storage gosh_protocol:call result{ok:1b,stage:30,can_equip:1b} run data modify storage gosh_loadout:runtime field_equip set value 1b
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
