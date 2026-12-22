# Chapter 只在同步调度期间回送当前玩家的命令，持久化的旧请求不能自行重放。
data modify storage gosh_spawn:work out set value {ok:0b,reason:"unauthorized"}
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_chapter",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run return 0
data modify storage gosh_protocol:call packet set value {}
function gosh_spawn:internal/call/chapter/authorize
execute unless data storage gosh_spawn:work res{ok:1b} run return 0
execute unless data storage gosh_spawn:work res.order.zone run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work res.order
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req
execute if score #diff gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work out set value {ok:1b}
