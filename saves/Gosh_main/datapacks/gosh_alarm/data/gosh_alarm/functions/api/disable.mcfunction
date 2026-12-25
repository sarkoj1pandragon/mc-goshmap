execute if data storage gosh_alarm:runtime info{state:"blocked"} run return 0
data modify storage gosh_alarm:state enabled set value 0b
data modify storage gosh_alarm:runtime info.state set value "standby"
function gosh_alarm:internal/reset
function gosh_core:api/refresh
function gosh_alarm:api/status
