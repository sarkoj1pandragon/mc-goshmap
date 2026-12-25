scoreboard objectives add gosh.al.tmp dummy
scoreboard players set #max gosh.al.tmp 120
scoreboard players set #hundred gosh.al.tmp 100
scoreboard players set #mode gosh.al.tmp -1
scoreboard players set #clock gosh.al.tmp 0
scoreboard players add #ring gosh.al.tmp 0
scoreboard players add #last gosh.al.tmp 0
data remove storage gosh_alarm:runtime gun
data remove storage gosh_alarm:runtime meters
data remove storage gosh_alarm:work temp
bossbar add gosh_alarm:warning {"text":"暴露"}
bossbar set gosh_alarm:warning visible false
bossbar set gosh_alarm:warning players
bossbar set gosh_alarm:warning style notched_10
execute unless data storage gosh_alarm:state enabled run data modify storage gosh_alarm:state enabled set value 1b
execute if data storage gosh_alarm:runtime info{state:"standby"} if data storage gosh_alarm:state {enabled:1b} run data modify storage gosh_alarm:runtime info.state set value "active"
