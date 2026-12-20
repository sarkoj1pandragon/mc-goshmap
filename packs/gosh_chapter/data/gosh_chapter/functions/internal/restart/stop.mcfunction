# 先核对落点，缺失时保留旧局和现有敌人。
function gosh_chapter:internal/restart/hub
data modify storage gosh_protocol:call result set value {ok:0b,reason:"hub_unavailable"}
execute unless score #hub_ready gosh.ch.tmp matches 1 run return 0
# 204 室整备阶段尚未出车，没有敌人轮次。
execute unless data storage gosh_chapter:state run{chapter_stage:0} run function gosh_chapter:internal/restart/stop_field
execute unless data storage gosh_chapter:state run{chapter_stage:0} unless data storage gosh_chapter:work accepted run return 0
data modify storage gosh_chapter:state pending set value {kind:"restart",step:"stopped"}
data modify storage gosh_chapter:state pending.run_id set from storage gosh_chapter:state run.id
