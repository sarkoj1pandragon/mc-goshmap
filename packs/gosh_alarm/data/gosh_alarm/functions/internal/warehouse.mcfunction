function gosh_chapter:api/query_task
data modify storage gosh_alarm:work chapter set from storage gosh_protocol:call result
data remove storage gosh_protocol:call result
execute if data storage gosh_alarm:work chapter{stage:50} run data modify storage gosh_alarm:work zone.ok set value 0b
