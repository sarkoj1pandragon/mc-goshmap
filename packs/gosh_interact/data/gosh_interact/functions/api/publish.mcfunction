scoreboard objectives add gosh.it.tmp dummy
scoreboard players set #clock gosh.it.tmp 4
scoreboard players add #serial gosh.it.tmp 0
execute if data storage gosh_interact:runtime info{state:"standby"} run data modify storage gosh_interact:runtime info.state set value "active"
