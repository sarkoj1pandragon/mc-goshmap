data modify storage gosh_spawn:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_spawn"}
function gosh_core:api/ready
