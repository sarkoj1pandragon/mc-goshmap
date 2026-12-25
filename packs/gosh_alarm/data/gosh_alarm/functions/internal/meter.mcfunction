# 基数120，30/40/60刻分别每刻 +4/+3/+2。完全遮挡每刻 -6，1秒消退。
data modify storage gosh_alarm:work current set from storage gosh_alarm:work eye.observers[0]
data remove storage gosh_alarm:work eye.observers[0]
execute store result score #id gosh.al.tmp run data get storage gosh_alarm:work current.id
scoreboard players set #value gosh.al.tmp 0
execute if data storage gosh_alarm:runtime meters[0] run function gosh_alarm:internal/lookup
execute if data storage gosh_alarm:work current{seen:0b} run scoreboard players remove #value gosh.al.tmp 6
execute if data storage gosh_alarm:work current{seen:1b,limit:30} run scoreboard players add #value gosh.al.tmp 4
execute if data storage gosh_alarm:work current{seen:1b,limit:40} run scoreboard players add #value gosh.al.tmp 3
execute if data storage gosh_alarm:work current{seen:1b,limit:60} run scoreboard players add #value gosh.al.tmp 2
scoreboard players operation #value gosh.al.tmp < #max gosh.al.tmp
scoreboard players operation #peak gosh.al.tmp > #value gosh.al.tmp
execute if score #value gosh.al.tmp matches 1.. store result storage gosh_alarm:work current.value int 1 run scoreboard players get #value gosh.al.tmp
execute if score #value gosh.al.tmp matches 1.. run data modify storage gosh_alarm:work next append from storage gosh_alarm:work current
execute if data storage gosh_alarm:work eye.observers[0] run function gosh_alarm:internal/meter
