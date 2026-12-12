data modify storage gosh_protocol:call packet set value {}
data remove storage gosh_protocol:call result
function #gosh_safehouse:loadout_close_session
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
