function gosh_safehouse:internal/close_difficulty
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/close_loadout
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
