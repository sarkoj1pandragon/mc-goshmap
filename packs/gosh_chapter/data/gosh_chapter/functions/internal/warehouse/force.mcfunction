execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_alarm",state:"active"}] run return 0
data modify storage gosh_protocol:call packet set value {source:"chapter",reason:"final"}
execute if data storage gosh_chapter:state run{chapter_stage:30} run data modify storage gosh_protocol:call packet.reason set value "front"
data modify storage gosh_protocol:call packet.context set from storage gosh_chapter:state run.spawn
function gosh_alarm:api/force
execute if data storage gosh_protocol:call result{ok:1b} run data remove storage gosh_chapter:state run.facts.warehouse.front_alarm
execute if data storage gosh_protocol:call result{ok:1b} run data remove storage gosh_chapter:state run.facts.warehouse.final_alarm
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
