execute unless data storage gosh_chapter:state run.facts{ledger_verified:1b} run return 0
execute if data storage gosh_chapter:state run{settled:1b} run return 0
data modify storage gosh_chapter:work command set value "evac"
function gosh_chapter:internal/warehouse/apply
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
data remove storage gosh_chapter:work accepted
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run function gosh_chapter:internal/restart/stop_field
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run return 0
function gosh_chapter:internal/stats/summary
data modify storage gosh_chapter:state last_completion set from storage gosh_chapter:work stats
data modify storage gosh_chapter:state run.settled set value 1b
# 战绩在上车时封存。只记录这次成功撤离，已经结算的旧档不会自动转场。
data modify storage gosh_chapter:state pending set value {kind:"epilogue",step:"pickup",elapsed:0,ticket:0b}
data modify storage gosh_chapter:state pending.run_id set from storage gosh_chapter:state run.id
execute in minecraft:overworld store success storage gosh_chapter:state pending.ticket byte 1 run forceload add 45 -15
execute at @s run playsound gosh:pickup_escape block @s ~ ~ ~ 0.9 1
effect give @s minecraft:blindness 4 0 true
title @s clear
title @s times 10 58 12
title @s title {"text":"■","font":"gosh:evac","color":"black"}
data modify storage gosh_protocol:call result set value {ok:1b}
