data modify storage gosh_safehouse:runtime stage_ok set value 0b
data modify storage gosh_protocol:call packet set value {from:"motel_204"}
data remove storage gosh_protocol:call result
function #gosh_safehouse:chapter_query_stage
execute if data storage gosh_protocol:call result{ok:1b,stage:0} run data modify storage gosh_safehouse:runtime stage_ok set value 1b
execute if data storage gosh_protocol:call result{ok:0b,reason:"not_started"} run data modify storage gosh_safehouse:runtime stage_ok set value 1b
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
