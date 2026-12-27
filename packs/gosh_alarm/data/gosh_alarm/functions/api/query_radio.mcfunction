# 只比对完整片区凭据，不触发观察、警戒或刷怪。
data remove storage gosh_alarm:work radio_check
data modify storage gosh_alarm:work radio_check set from storage gosh_protocol:call packet.context
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_alarm:runtime info{state:"active"} run return 0
execute unless data storage gosh_alarm:work radio_check.zone_epoch run return 0
execute unless data storage gosh_alarm:runtime context.zone_epoch run return 0
execute store success score #ra_stale gosh.al.tmp run data modify storage gosh_alarm:work radio_check set from storage gosh_alarm:runtime context
execute if score #ra_stale gosh.al.tmp matches 1 run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
execute if score #ring gosh.al.tmp matches 1.. run data modify storage gosh_protocol:call result.ringing set value 1b
execute if score #ring gosh.al.tmp matches 1.. run data modify storage gosh_protocol:call result.source set from storage gosh_alarm:state last.source
