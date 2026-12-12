data modify storage gosh_protocol:call packet set value {from:"motel_204",query:1b}
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_set_difficulty
data remove storage gosh_safehouse:work tier
data modify storage gosh_safehouse:work tier set from storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
