data modify storage gosh_spawn:work out set value {ok:0b,reason:"stale_context"}
execute unless data storage gosh_spawn:state order run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:state order
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req
execute if score #diff gosh.sp.tmp matches 1 run return 0
function gosh_spawn:internal/set_zone_state
