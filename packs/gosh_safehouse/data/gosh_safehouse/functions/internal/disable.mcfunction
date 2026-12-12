function gosh_safehouse:internal/close_sessions
data modify storage gosh_safehouse:state enabled set value 0b
data modify storage gosh_safehouse:runtime info.state set value "standby"
function gosh_core:api/refresh
