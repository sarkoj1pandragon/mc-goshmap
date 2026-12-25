# Chapter 在状态提交前请求并核实实际结果。
data modify storage gosh_interact:work command set value {}
data modify storage gosh_interact:work command set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless data storage gosh_interact:work command.visit run return 0
execute unless data storage gosh_interact:state session.visit run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
data modify storage gosh_interact:work session set value {}
data modify storage gosh_interact:work session.owner set from entity @s UUID
data modify storage gosh_interact:work session.run_id set from storage gosh_interact:work command.run_id
data modify storage gosh_interact:work session.visit set from storage gosh_interact:work command.visit
execute store success score #diff gosh.it.tmp run data modify storage gosh_interact:work session set from storage gosh_interact:state session
execute if score #diff gosh.it.tmp matches 1 run return 0
execute if data storage gosh_interact:work command{action:"cut"} run function gosh_interact:internal/warehouse/apply/cut
execute if data storage gosh_interact:work command{action:"restore"} run function gosh_interact:internal/warehouse/apply/restore
execute if data storage gosh_interact:work command{action:"plant"} run function gosh_interact:internal/warehouse/apply/plant
execute if data storage gosh_interact:work command{action:"blast"} run function gosh_interact:internal/warehouse/apply/blast
execute if data storage gosh_interact:work command{action:"ledger"} run function gosh_interact:internal/warehouse/apply/ledger
execute if data storage gosh_interact:work command{action:"evac"} run function gosh_interact:internal/warehouse/apply/evac
