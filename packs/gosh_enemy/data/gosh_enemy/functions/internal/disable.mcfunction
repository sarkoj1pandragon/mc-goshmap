execute if data storage gosh_enemy:state bleach run function gosh_enemy:internal/bleach/stop
data modify storage gosh_enemy:state enabled set value 0b
data modify storage gosh_enemy:runtime info.state set value "standby"
data remove storage gosh_enemy:runtime ui
function gosh_core:api/refresh
