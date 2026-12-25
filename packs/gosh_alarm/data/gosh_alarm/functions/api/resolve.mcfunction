execute unless data storage gosh_alarm:runtime info{state:"blocked"} run return 0
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_spawn"}] run return 0
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_enemy"}] run return 0
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_chapter"}] run return 0
data modify storage gosh_alarm:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_alarm"}
function gosh_core:api/ready
