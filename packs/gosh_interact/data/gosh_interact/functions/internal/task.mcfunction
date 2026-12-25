data remove storage gosh_protocol:call result
function gosh_chapter:api/query_task
data modify storage gosh_interact:work task set value {}
data modify storage gosh_interact:work task set from storage gosh_protocol:call result
data remove storage gosh_protocol:call result
data remove storage gosh_interact:work expect
data modify storage gosh_interact:work expect.run_id set from storage gosh_interact:work task.run_id
data modify storage gosh_interact:work expect.card_source set from storage gosh_interact:work task.card_source
