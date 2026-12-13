data modify storage gosh_hub:state enabled set value 0b
data modify storage gosh_hub:runtime info.state set value "standby"
function gosh_core:api/refresh
