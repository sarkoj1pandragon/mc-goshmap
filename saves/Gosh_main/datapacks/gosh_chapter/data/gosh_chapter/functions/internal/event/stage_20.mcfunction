execute if data storage gosh_chapter:runtime drive run data modify storage gosh_protocol:call result set value {ok:1b,pending:1b}
execute if data storage gosh_chapter:runtime drive run return 0
function gosh_chapter:internal/event/verify
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_card"}
execute unless data storage gosh_chapter:work proof{ok:1b} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_spawn",state:"active"}] run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run return 0
data modify storage gosh_protocol:call packet set value {scene:"s2"}
function gosh_chapter:internal/call/spawn/prepare_scene
data modify storage gosh_protocol:call result set value {ok:0b,reason:"warehouse_unavailable"}
execute unless data storage gosh_chapter:work res{ok:1b,scene:"s2"} run return 0
scoreboard players add @s gosh.ch.death 0
scoreboard players add @s gosh.ch.leave 0
scoreboard players operation #carLeave gosh.ch.tmp = @s gosh.ch.leave
scoreboard players operation #carDeath gosh.ch.tmp = @s gosh.ch.death
execute store result score #departureOp gosh.ch.tmp run data get storage gosh_chapter:state run.visits.s1.op
data modify storage gosh_chapter:runtime drive set value {ticket:0b}
data modify storage gosh_chapter:runtime drive.owner set from entity @s UUID
execute in minecraft:overworld store success storage gosh_chapter:runtime drive.ticket byte 1 run forceload add 382 36
scoreboard players set #drive gosh.ch.tmp 60
execute at @s run playsound gosh:car_start block @s ~ ~ ~ 0.92 1
title @s actionbar {"text":"前往货仓 · 3    离开车旁可取消","color":"gold"}
data modify storage gosh_protocol:call result set value {ok:1b,pending:1b}
