execute unless data storage gosh_checkpoint:runtime info{state:"active"} run return 0
data modify storage gosh_checkpoint:state enabled set value 0b
data modify storage gosh_checkpoint:runtime info.state set value "standby"
function gosh_core:api/refresh
function gosh_checkpoint:api/status
