execute unless data storage gosh_radio:runtime info{state:"blocked"} run return 0
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run return 0
data modify storage gosh_radio:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_radio"}
function gosh_core:api/ready
