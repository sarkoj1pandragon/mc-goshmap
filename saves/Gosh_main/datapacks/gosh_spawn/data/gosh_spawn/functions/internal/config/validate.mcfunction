data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.zone set from storage gosh_spawn:work zones[0].zone
data modify storage gosh_protocol:call packet.points set from storage gosh_spawn:work zones[0].points
data modify storage gosh_protocol:call packet.entrances set from storage gosh_spawn:work zones[0].entrances
data modify storage gosh_protocol:call packet.wave set from storage gosh_spawn:work zones[0].wave
execute store result storage gosh_protocol:call packet.must int 1 run scoreboard players get #must gosh.sp.tmp
function gosh_spawn:internal/call/enemy/prepare
execute unless data storage gosh_spawn:work res{ok:1b} run data modify storage gosh_spawn:work out set from storage gosh_spawn:work res
