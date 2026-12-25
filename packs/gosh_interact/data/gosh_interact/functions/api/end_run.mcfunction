# 手册重开已通过最后一次检查，Chapter 仍保留旧局号。场景一领卡时还没有货仓会话。
data remove storage gosh_interact:work ending_run
execute if data storage gosh_protocol:call packet{from:"gosh_chapter"} run data modify storage gosh_interact:work ending_run set from storage gosh_protocol:call packet.run_id
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_request"}
execute unless data storage gosh_interact:work ending_run run return 0
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0

function gosh_interact:internal/task
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_run"}
execute unless data storage gosh_interact:work task.run_id run return 0
execute if data storage gosh_interact:work task{playable:1b} run return 0
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work ending_run set from storage gosh_interact:work task.run_id
execute if score #diff gosh.it.tmp matches 1 run return 0

clear @s minecraft:paper{gosh_interact:"keycard_warehouse"}
data remove storage gosh_interact:state ticket
data remove storage gosh_interact:state restored
data remove storage gosh_interact:state pending_inv
function gosh_interact:internal/warehouse/clear
data modify storage gosh_protocol:call result set value {ok:1b}
