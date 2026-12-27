# 场景一脚本只读查询。无入参，不占用工作区。调用方只在公共槽空闲时调用，用后清理 result。
execute unless data storage gosh_enemy:runtime info{state:"active"} run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
execute unless data storage gosh_enemy:state field.alert run data modify storage gosh_protocol:call result.patrol set from storage gosh_enemy:config active.global.patrol_sight
execute if data storage gosh_enemy:state field.alert run data modify storage gosh_protocol:call result.patrol set from storage gosh_enemy:state tuning.alert_sight
execute unless data storage gosh_enemy:state field.alert run data modify storage gosh_protocol:call result.high set from storage gosh_enemy:state tuning.high_sight
execute if data storage gosh_enemy:state field.alert run data modify storage gosh_protocol:call result.high set from storage gosh_enemy:state tuning.high_alert_sight
data modify storage gosh_protocol:call result.radio set from storage gosh_enemy:config active.actors.RS-05.sight
data modify storage gosh_protocol:call result.billboard set from storage gosh_enemy:config active.actors.RS-06.sight
