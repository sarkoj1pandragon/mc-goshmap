execute if data storage gosh_radio:runtime info{state:"blocked"} run data modify storage gosh_radio:runtime info.missing append value "gosh_chapter"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_alarm"}] run data modify storage gosh_radio:runtime info.optional_missing append value "gosh_alarm"
execute unless data storage gosh_protocol:catalog current.ready[{id:"gosh_enemy"}] run data modify storage gosh_radio:runtime info.optional_missing append value "gosh_enemy"
scoreboard objectives add gosh.ra.tmp dummy
scoreboard players reset #poll gosh.ra.tmp
data remove storage gosh_radio:runtime pending
data remove storage gosh_radio:work frame
execute unless data storage gosh_radio:state enabled run data modify storage gosh_radio:state enabled set value 1b
execute if data storage gosh_radio:runtime info{state:"standby"} if data storage gosh_radio:state {enabled:1b} run data modify storage gosh_radio:runtime info.state set value "active"
data modify storage gosh_protocol:call packet set from storage gosh_radio:runtime info
function gosh_core:api/publish
