scoreboard objectives add gosh.sp.tmp dummy
scoreboard players set #scale gosh.sp.tmp 32
execute unless data storage gosh_spawn:state overrides run data modify storage gosh_spawn:state overrides set value []
execute unless data storage gosh_spawn:state paused run data modify storage gosh_spawn:state paused set value 0b
execute unless data storage gosh_spawn:state scenes.s1 run data modify storage gosh_spawn:state scenes.s1 set value {round:0,clear_epoch:0,consumed:[]}
execute unless data storage gosh_spawn:state scenes.s2 run data modify storage gosh_spawn:state scenes.s2 set value {round:0,clear_epoch:0,consumed:[]}
function gosh_spawn:internal/config/load
data remove storage gosh_spawn:runtime pending
data modify storage gosh_spawn:runtime info.state set value "active"
