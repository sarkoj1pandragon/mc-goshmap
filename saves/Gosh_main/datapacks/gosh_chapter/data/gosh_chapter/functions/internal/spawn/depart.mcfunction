data modify storage gosh_chapter:work order set value {scene:"s1",zone:"1a"}
data modify storage gosh_chapter:work order.op set from storage gosh_chapter:state pending.op
data modify storage gosh_chapter:work order.run_id set from storage gosh_chapter:state pending.run_id
data modify storage gosh_chapter:work order.clear_epoch set from storage gosh_chapter:state pending.clear_epoch
data modify storage gosh_chapter:work order.round set from storage gosh_chapter:state pending.target_round
function gosh_chapter:internal/spawn/send
execute unless data storage gosh_chapter:work accepted run return 0
data modify storage gosh_chapter:state pending.spawn_context set from storage gosh_chapter:work res.context
data modify storage gosh_chapter:state pending.receipts.begin_round set value 1b
data modify storage gosh_chapter:state pending.step set value "begin_round"
data modify storage gosh_chapter:state pending.warned set value 0b
