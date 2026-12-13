data modify storage gosh_loadout:state enabled set value 1b
function gosh_loadout:internal/start
function gosh_core:api/refresh
data modify storage gosh_protocol:call packet set value {state:"active"}
data remove storage gosh_protocol:call result
function #gosh_loadout:on_state_change
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
