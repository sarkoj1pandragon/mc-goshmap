execute if data storage gosh_checkpoint:runtime info{state:"blocked"} run return 0
data modify storage gosh_checkpoint:state enabled set value 1b
data modify storage gosh_checkpoint:runtime info.state set value "active"
function gosh_core:api/refresh
function gosh_checkpoint:api/status
