# 204 室仍能换档。旧存档缺锁档快照时，也只通过公开查询取当前档位。
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
data modify storage gosh_chapter:work saved_stats_call set value {}
data modify storage gosh_chapter:work saved_stats_call.packet set from storage gosh_protocol:call packet
data modify storage gosh_chapter:work saved_stats_call.result set from storage gosh_protocol:call result
data modify storage gosh_protocol:call packet set value {query:1b}
data remove storage gosh_protocol:call result
function #gosh_chapter:call/loadout/set_difficulty
execute if data storage gosh_protocol:call result{ok:1b} run data modify storage gosh_chapter:work stats.tier set from storage gosh_protocol:call result.tier
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
data modify storage gosh_protocol:call packet set from storage gosh_chapter:work saved_stats_call.packet
data modify storage gosh_protocol:call result set from storage gosh_chapter:work saved_stats_call.result
data remove storage gosh_chapter:work saved_stats_call
