data modify storage gosh_loadout:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_loadout"}
function gosh_core:api/ready
