execute unless data storage gosh_checkpoint:runtime info{state:"blocked"} run return 0
execute unless data storage gosh_checkpoint:runtime {items:1b} run return 0
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_loadout"}] run return 0
execute unless data storage gosh_protocol:catalog current.packages[{id:"gosh_loadout",reserve_slot:1b}] run return 0
data modify storage gosh_checkpoint:runtime info.state set value "standby"
data modify storage gosh_protocol:call packet set value {id:"gosh_checkpoint"}
function gosh_core:api/ready
