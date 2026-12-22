data remove storage gosh_loadout:runtime field_equip
data modify storage gosh_loadout:runtime stage_ok set value 1b
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run function gosh_loadout:internal/query_stage
