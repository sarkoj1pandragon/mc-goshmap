function gosh_loadout:internal/close_sessions
data modify storage gosh_loadout:state enabled set value 0b
data modify storage gosh_loadout:runtime info.state set value "standby"
function gosh_core:api/refresh
data modify storage gosh_protocol:call packet set value {state:"standby"}
data remove storage gosh_protocol:call result
function #gosh_loadout:on_state_change
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
