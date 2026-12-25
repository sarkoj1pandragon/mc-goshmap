# 同一刻重复调用、上一刻未持枪、换弹增加及整匣卸弹均不报警。
execute store result score #gunNext gosh.al.tmp run data get storage gosh_alarm:runtime gun.next
execute unless score #gunTime gosh.al.tmp = #gunNext gosh.al.tmp run return 0
execute store result score #gunDelta gosh.al.tmp run data get storage gosh_alarm:runtime gun.total
scoreboard players operation #gunDelta gosh.al.tmp -= #gunTotal gosh.al.tmp
execute if score #gunDelta gosh.al.tmp matches 1 run scoreboard players set #shot gosh.al.tmp 1
