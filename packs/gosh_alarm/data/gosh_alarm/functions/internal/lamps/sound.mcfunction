# 每次发声后等 80 刻，间隔独立于闪灯和警报剩余时间。
scoreboard players set #beep gosh.al.tmp 80
# 坐标取灯体中心。音量参数扩大可听范围，按原版距离衰减，不设远端保底音量。
execute if data storage gosh_alarm:runtime context{zone:"1a"} run playsound minecraft:block.note_block.bit master @s 3.5 3.5 -426.5 10 1.15
execute if data storage gosh_alarm:runtime context{zone:"1b"} run playsound minecraft:block.note_block.bit master @s 5.5 -8.5 -457.5 7 1.15
execute if data storage gosh_alarm:runtime context{zone:"2a"} run playsound minecraft:block.note_block.bit master @s 405.5 3.5 19.5 7 1.15
execute if data storage gosh_alarm:runtime context{zone:"2b"} run playsound minecraft:block.note_block.bit master @s 406.5 3.5 -20.5 10 1.15
