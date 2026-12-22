data modify storage gosh_spawn:state enabled set value 0b
data modify storage gosh_spawn:runtime info.state set value "standby"
function gosh_core:api/refresh
