# 0 静音，1 潜行，2 车库地下和主仓，3 战斗，4 结案。只给出目标曲，客户端维护唯一的非定位声源。
execute if data storage gosh_radio:work frame.settled run data modify storage gosh_radio:work out.music set value 4
execute if data storage gosh_radio:work frame.settled run return 0
data modify storage gosh_radio:work out.music set value 1
execute if data storage gosh_radio:work frame{stage:15} run data modify storage gosh_radio:work out.music set value 2
execute if data storage gosh_radio:work frame{stage:40} run data modify storage gosh_radio:work out.music set value 2
execute if data storage gosh_radio:work frame{stage:0} run return 0
execute if data storage gosh_radio:work frame{stage:20} run return 0
# 断电也可交战。连续确认目击 1 秒才起战斗曲，失去目击后缓冲 5 秒，不会请求报警。
execute unless data storage gosh_radio:work frame.contact run scoreboard players set #contact gosh.ra.tmp 0
execute if data storage gosh_radio:work frame.contact unless score #contact gosh.ra.tmp matches 5.. run scoreboard players add #contact gosh.ra.tmp 1
execute if score #linger gosh.ra.tmp matches 1.. run scoreboard players remove #linger gosh.ra.tmp 1
execute if score #contact gosh.ra.tmp matches 5.. run scoreboard players set #linger gosh.ra.tmp 25
execute if score #linger gosh.ra.tmp matches 1.. run data modify storage gosh_radio:work out.music set value 3
execute if data storage gosh_radio:work frame.combat run data modify storage gosh_radio:work out.music set value 3
execute if data storage gosh_radio:work frame.ringing run data modify storage gosh_radio:work out.music set value 3
