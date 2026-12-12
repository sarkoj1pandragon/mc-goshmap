data modify storage gosh_safehouse:runtime stage_ok set value 1b
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run function gosh_safehouse:internal/query_stage
