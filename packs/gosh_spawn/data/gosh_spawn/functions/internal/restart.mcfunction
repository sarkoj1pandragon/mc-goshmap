# Chapter 会同步回调 set_zone_state，不能在外层依赖 Spawn 的 work 临时槽。
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute if data storage gosh_spawn:runtime info{state:"active"} run data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_chapter"}
execute if data storage gosh_spawn:runtime info{state:"active"} run function #gosh_spawn:call/chapter/restart
data remove storage gosh_protocol:call packet
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s [{"text":"[重开] 未完成 · ","color":"red"},{"nbt":"result.reason","storage":"gosh_protocol:call"},{"text":"。请检查当前阶段与服务状态后，用行动手册重试。","color":"gray"}]
