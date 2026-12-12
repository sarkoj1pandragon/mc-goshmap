data modify storage gosh_safehouse:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_safehouse"}
function gosh_core:api/ready
