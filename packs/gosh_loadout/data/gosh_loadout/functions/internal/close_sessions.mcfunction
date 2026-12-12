function gosh_loadout:internal/close_session
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run function gosh_loadout:internal/close_difficulty
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
