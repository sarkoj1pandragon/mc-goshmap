data modify storage gosh_protocol:call packet set value {}
data remove storage gosh_protocol:call result
function #gosh_loadout:close_difficulty
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
