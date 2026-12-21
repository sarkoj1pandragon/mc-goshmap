# 调整自主发现许可，不改追踪属性或模组射程。当前已明确的两类固定哨。
data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_actor"}
execute if data storage gosh_enemy:work req.actor_id unless data storage gosh_enemy:work req{actor_id:"RS-01"} unless data storage gosh_enemy:work req{actor_id:"RS-10"} run return 0
data modify storage gosh_enemy:work out.reason set value "invalid_distance"
execute if data storage gosh_enemy:work req.reset unless data storage gosh_enemy:work req{reset:1b} run return 0
execute if data storage gosh_enemy:work req.reset if data storage gosh_enemy:work req.distance run return 0
execute if data storage gosh_enemy:work req.distance run function gosh_enemy:internal/sight/number
execute if data storage gosh_enemy:work req.distance unless score #valid gosh.en.tmp matches 1 run return 0
execute unless data storage gosh_enemy:work req.actor_id if data storage gosh_enemy:work req.reset run data modify storage gosh_enemy:state tuning.sight set from storage gosh_enemy:runtime defaults.sight
execute unless data storage gosh_enemy:work req.actor_id if data storage gosh_enemy:work req.distance run data modify storage gosh_enemy:state tuning.sight set from storage gosh_enemy:work req.distance
data modify storage gosh_enemy:work out set value {ok:1b,source:"default"}
data modify storage gosh_enemy:work out.distance set from storage gosh_enemy:state tuning.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-01"} if data storage gosh_enemy:work req.reset run data remove storage gosh_enemy:state tuning.actor_overrides.RS-01.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-01"} if data storage gosh_enemy:work req.reset unless data storage gosh_enemy:config active.actors.RS-01{sight:0} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-01.sight set from storage gosh_enemy:config active.actors.RS-01.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-01"} if data storage gosh_enemy:work req.distance run data modify storage gosh_enemy:state tuning.actor_overrides.RS-01.sight set from storage gosh_enemy:work req.distance
execute if data storage gosh_enemy:work req{actor_id:"RS-01"} if data storage gosh_enemy:state tuning.actor_overrides.RS-01.sight run data modify storage gosh_enemy:work out.distance set from storage gosh_enemy:state tuning.actor_overrides.RS-01.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-01"} if data storage gosh_enemy:state tuning.actor_overrides.RS-01.sight run data modify storage gosh_enemy:work out.source set value "actor"
execute if data storage gosh_enemy:work req{actor_id:"RS-10"} if data storage gosh_enemy:work req.reset run data remove storage gosh_enemy:state tuning.actor_overrides.RS-10.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-10"} if data storage gosh_enemy:work req.reset unless data storage gosh_enemy:config active.actors.RS-10{sight:0} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-10.sight set from storage gosh_enemy:config active.actors.RS-10.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-10"} if data storage gosh_enemy:work req.distance run data modify storage gosh_enemy:state tuning.actor_overrides.RS-10.sight set from storage gosh_enemy:work req.distance
execute if data storage gosh_enemy:work req{actor_id:"RS-10"} if data storage gosh_enemy:state tuning.actor_overrides.RS-10.sight run data modify storage gosh_enemy:work out.distance set from storage gosh_enemy:state tuning.actor_overrides.RS-10.sight
execute if data storage gosh_enemy:work req{actor_id:"RS-10"} if data storage gosh_enemy:state tuning.actor_overrides.RS-10.sight run data modify storage gosh_enemy:work out.source set value "actor"
