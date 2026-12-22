data modify storage gosh_chapter:work order set from storage gosh_chapter:work visit
data remove storage gosh_chapter:work order.visited
data modify storage gosh_chapter:work order.run_id set from storage gosh_chapter:state run.id
execute if data storage gosh_chapter:work jump{fresh:1b} run data modify storage gosh_chapter:work order.run_id set from storage gosh_chapter:state next_run
data modify storage gosh_chapter:work order.scene set from storage gosh_chapter:work target.scene
data modify storage gosh_chapter:work order.zone set from storage gosh_chapter:work destination
function gosh_chapter:internal/spawn/send
execute unless data storage gosh_chapter:work accepted run data modify storage gosh_protocol:call result set value {ok:0b,reason:"spawn_failed"}
execute unless data storage gosh_chapter:work accepted run data modify storage gosh_protocol:call result.detail set from storage gosh_chapter:work res
