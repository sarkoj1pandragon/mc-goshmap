data modify storage gosh_sample:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_sample"}
function gosh_core:api/ready
