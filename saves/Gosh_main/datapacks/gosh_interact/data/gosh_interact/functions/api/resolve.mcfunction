execute unless data storage gosh_interact:runtime info{state:"blocked"} run return 0
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run return 0
data modify storage gosh_interact:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_interact"}
function gosh_core:api/ready
