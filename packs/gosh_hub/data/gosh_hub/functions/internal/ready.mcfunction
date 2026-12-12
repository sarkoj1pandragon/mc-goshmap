data modify storage gosh_hub:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_hub"}
function gosh_core:api/ready
