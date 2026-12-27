# 只比对完整片区凭据，不触发观察、警戒或刷怪。
data remove storage gosh_enemy:work radio_check
data modify storage gosh_enemy:work radio_check set from storage gosh_protocol:call packet.context
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_enemy:runtime info{state:"active"} run return 0
execute unless data storage gosh_enemy:work radio_check.zone_epoch run return 0
execute unless data storage gosh_enemy:state field.context.zone_epoch run return 0
execute store success score #ra_stale gosh.en.tmp run data modify storage gosh_enemy:work radio_check set from storage gosh_enemy:state field.context
execute if score #ra_stale gosh.en.tmp matches 1 run return 0
execute if data storage gosh_enemy:state field{stopped:1b} run return 0
execute if data storage gosh_enemy:state field.legacy run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
execute if data storage gosh_enemy:state field.alert{phase:"combat"} run data modify storage gosh_protocol:call result.combat set value 1b
execute if score #contact gosh.en.tmp matches 1 run data modify storage gosh_protocol:call result.contact set value 1b
execute if entity @e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.actor,tag=!gosh.en.bleach,scores={gosh.en.scene=3},limit=1] run data modify storage gosh_protocol:call result.guards set value 1b
execute if entity @e[type=tacznpcs:npc,tag=gosh.en.bleach,nbt=!{Health:0f},limit=1] run data modify storage gosh_protocol:call result.cleaner set value 1b
