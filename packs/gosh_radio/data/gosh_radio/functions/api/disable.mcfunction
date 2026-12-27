execute if data storage gosh_radio:runtime info{state:"blocked"} run return 0
data modify storage gosh_radio:state enabled set value 0b
data modify storage gosh_radio:runtime info.state set value "standby"
data remove storage gosh_radio:runtime pending
scoreboard players reset #poll gosh.ra.tmp
function gosh_core:api/refresh
function gosh_radio:api/status
