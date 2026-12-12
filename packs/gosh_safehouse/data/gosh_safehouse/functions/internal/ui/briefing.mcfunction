function gosh_safehouse:internal/briefing
function gosh_safehouse:internal/close_difficulty
function gosh_safehouse:internal/check_stage
execute if data storage gosh_safehouse:runtime {stage_ok:1b} if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/difficulty
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/unavailable
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
