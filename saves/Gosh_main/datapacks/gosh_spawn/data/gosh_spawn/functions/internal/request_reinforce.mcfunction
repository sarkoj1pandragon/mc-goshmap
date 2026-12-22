data modify storage gosh_spawn:work out set value {ok:0b,reason:"stale_context"}
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run return 0
execute if data storage gosh_spawn:state {paused:1b} run return 0
execute unless data storage gosh_spawn:work req.context.zone_epoch run return 0
execute unless data storage gosh_spawn:state context run return 0
execute if data storage gosh_spawn:state context{zone:"off"} run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:state context
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req.context
execute if score #diff gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work req.zone set from storage gosh_spawn:state context.zone
function gosh_spawn:internal/zone
data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.context set from storage gosh_spawn:work req.context
data modify storage gosh_protocol:call packet.power_cut set from storage gosh_spawn:work req.power_cut
data modify storage gosh_protocol:call packet.alert_only set from storage gosh_spawn:work req.alert_only
data modify storage gosh_protocol:call packet.wave set from storage gosh_spawn:work z.wave
data modify storage gosh_protocol:call packet.entrances set from storage gosh_spawn:work z.entrances
function gosh_spawn:internal/call/enemy/reinforce
data modify storage gosh_spawn:work out set from storage gosh_spawn:work res
