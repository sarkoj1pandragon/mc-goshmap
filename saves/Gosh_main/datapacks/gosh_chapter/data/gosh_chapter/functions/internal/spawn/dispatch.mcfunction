data modify storage gosh_chapter:work order set value {op:0}
data modify storage gosh_chapter:work order.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_chapter:work order.scene set from storage gosh_chapter:state run.scene
data modify storage gosh_chapter:work order.zone set from storage gosh_chapter:work zone
execute if data storage gosh_chapter:state run{scene:"s1"} if data storage gosh_chapter:state run.visits.s1{visited:1b} run data modify storage gosh_chapter:work order.round set from storage gosh_chapter:state run.visits.s1.round
execute if data storage gosh_chapter:state run{scene:"s1"} if data storage gosh_chapter:state run.visits.s1{visited:1b} run data modify storage gosh_chapter:work order.clear_epoch set from storage gosh_chapter:state run.visits.s1.clear_epoch
execute if data storage gosh_chapter:state run{scene:"s1"} if data storage gosh_chapter:state run.visits.s1{visited:1b} run data modify storage gosh_chapter:work order.op set from storage gosh_chapter:state run.visits.s1.op
execute if data storage gosh_chapter:state run{scene:"s2"} if data storage gosh_chapter:state run.visits.s2{visited:1b} run data modify storage gosh_chapter:work order.round set from storage gosh_chapter:state run.visits.s2.round
execute if data storage gosh_chapter:state run{scene:"s2"} if data storage gosh_chapter:state run.visits.s2{visited:1b} run data modify storage gosh_chapter:work order.clear_epoch set from storage gosh_chapter:state run.visits.s2.clear_epoch
execute if data storage gosh_chapter:state run{scene:"s2"} if data storage gosh_chapter:state run.visits.s2{visited:1b} run data modify storage gosh_chapter:work order.op set from storage gosh_chapter:state run.visits.s2.op
function gosh_chapter:internal/spawn/send
execute unless data storage gosh_chapter:work accepted run return 0
execute store success score #spawn_changed gosh.ch.tmp run data modify storage gosh_chapter:state run.spawn set from storage gosh_chapter:work res.context
execute if score #spawn_changed gosh.ch.tmp matches 1 run function gosh_chapter:internal/kills/context
