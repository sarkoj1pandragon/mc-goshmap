data modify storage gosh_enemy:state bleach set value {start:{leg:1,pos:[436.5d,0.0d,-31.5d],rot:[90.0f,0.0f]}}
data modify storage gosh_enemy:state bleach.key set from storage gosh_enemy:work req.key
# CP-30 始终从月台外出发。直达 CP-40 或没有快照的旧 CP-40 从暗室开始，重试记录优先。
execute if data storage gosh_enemy:work req{hidden:1b} run data modify storage gosh_enemy:state bleach.start set value {leg:9,pos:[413.5d,0.0d,-82.5d],rot:[90.0f,0.0f]}
execute if data storage gosh_enemy:work req{stage:40} run data modify storage gosh_enemy:state bleach.start set value {leg:9,pos:[413.5d,0.0d,-82.5d],rot:[90.0f,0.0f]}
execute if data storage gosh_enemy:work req.start run data modify storage gosh_enemy:state bleach.start set from storage gosh_enemy:work req.start
execute if data storage gosh_enemy:state bleach.start{dead:1b} run return 0
# CP-30 离前室约 120 格。仅在赶路时维持沿途区块，已由别人强加载的区块不认领。
# 缺脚本或通道堵死时最多保持约 30 秒，超时只撤销加载，不移动或销毁清洁工。
scoreboard players set #bleachTTL gosh.en.tmp 120
data modify storage gosh_enemy:state bleach.tickets set value {}
execute store success storage gosh_enemy:state bleach.tickets.c0 byte 1 run forceload add 436 -32
execute store success storage gosh_enemy:state bleach.tickets.c1 byte 1 run forceload add 424 -32
execute store success storage gosh_enemy:state bleach.tickets.c2 byte 1 run forceload add 424 -48
execute store success storage gosh_enemy:state bleach.tickets.c3 byte 1 run forceload add 424 -64
execute store success storage gosh_enemy:state bleach.tickets.c4 byte 1 run forceload add 424 -75
execute store success storage gosh_enemy:state bleach.tickets.c5 byte 1 run forceload add 400 -75
execute store success storage gosh_enemy:state bleach.tickets.c6 byte 1 run forceload add 410 -83
