execute if data storage gosh_alarm:runtime info{state:"blocked"} run return 0
data modify storage gosh_alarm:state enabled set value 1b
data modify storage gosh_alarm:runtime info.state set value "active"
function gosh_core:api/refresh
function gosh_alarm:api/status
