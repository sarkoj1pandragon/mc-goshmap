# 只接受当前现场的供电变更，不读取其他包的任务记录。
data modify storage gosh_enemy:work power set value {}
data modify storage gosh_enemy:work power set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute unless data storage gosh_enemy:runtime info{state:"active"} run return 0
execute unless data storage gosh_enemy:work power.context{scene:"s2"} run return 0
execute unless data storage gosh_enemy:state field{stopped:0b} run return 0
execute store success score #stale gosh.en.tmp run data modify storage gosh_enemy:work power.context set from storage gosh_enemy:state field.context
execute if score #stale gosh.en.tmp matches 1 run return 0
scoreboard players set #grid gosh.en.tmp 0
execute if data storage gosh_enemy:work power{power_cut:1b,context:{zone:"2a"}} run scoreboard players set #grid gosh.en.tmp 1
execute if data storage gosh_enemy:work power{power_cut:1b,context:{zone:"2b"}} run scoreboard players set #grid gosh.en.tmp 2
execute store result score #gridZone gosh.en.tmp run data get storage gosh_enemy:state field.context.zone_epoch
execute store result score #gridRound gosh.en.tmp run data get storage gosh_enemy:state field.context.round
data modify storage gosh_protocol:call result set value {ok:1b,ready:0b}
execute if score #grid gosh.en.tmp matches 1 if block 365 1 -2 minecraft:waxed_exposed_cut_copper positioned 366.5 0 -1.5 as @e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.sparky,tag=gosh.en.walk,scores={gosh.en.leg=7},nbt={NoAI:1b},distance=..0.45] if score @s gosh.en.zone = #gridZone gosh.en.tmp if score @s gosh.en.round = #gridRound gosh.en.tmp run data modify storage gosh_protocol:call result.ready set value 1b
