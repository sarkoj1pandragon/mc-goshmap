data modify storage gosh_enemy:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_enemy"}
function gosh_core:api/ready
