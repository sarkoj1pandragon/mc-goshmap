data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.context set from storage gosh_spawn:state context
data modify storage gosh_protocol:call packet.slot set from storage gosh_spawn:work queue[0].slot
data modify storage gosh_protocol:call packet.point set from storage gosh_spawn:work point
function gosh_spawn:internal/call/enemy/spawn
execute if data storage gosh_spawn:work res{ok:1b} if data storage gosh_spawn:work res.receipt.slot run function gosh_spawn:internal/queue/confirm
execute if score #done gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work problem set value {reason:"bad_reply"}
data modify storage gosh_spawn:work problem.point_id set from storage gosh_spawn:work point.id
data modify storage gosh_spawn:work problem.slot set from storage gosh_spawn:work queue[0].slot
data modify storage gosh_spawn:work problem.reason set from storage gosh_spawn:work res.reason
data modify storage gosh_spawn:work report.errors append from storage gosh_spawn:work problem
