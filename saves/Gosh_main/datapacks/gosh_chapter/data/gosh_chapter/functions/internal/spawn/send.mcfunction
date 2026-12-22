data remove storage gosh_chapter:work accepted
execute unless data storage gosh_chapter:work order.round run return 0
execute unless data storage gosh_chapter:work order.clear_epoch run return 0
execute unless data storage gosh_chapter:work order.run_id run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_spawn",state:"active"}] run return 0
data modify storage gosh_chapter:work authorization set from storage gosh_chapter:work order
data modify storage gosh_protocol:call packet set from storage gosh_chapter:work order
function gosh_chapter:internal/call/spawn/set_zone_state
data remove storage gosh_chapter:work authorization
execute unless data storage gosh_chapter:work res{ok:1b} run return 0
execute unless data storage gosh_chapter:work res.context.zone_epoch run return 0
data modify storage gosh_chapter:work cmp set from storage gosh_chapter:work res.context
data remove storage gosh_chapter:work cmp.zone_epoch
execute store success score #changed gosh.ch.tmp run data modify storage gosh_chapter:work cmp set from storage gosh_chapter:work order
execute if score #changed gosh.ch.tmp matches 0 run data modify storage gosh_chapter:work accepted set value 1b
