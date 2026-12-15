data modify storage gosh_enemy:state enabled set value 0b
data modify storage gosh_enemy:runtime info.state set value "standby"
data remove storage gosh_enemy:runtime ui
function gosh_core:api/refresh
