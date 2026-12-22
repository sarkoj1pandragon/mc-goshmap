data modify storage gosh_protocol:call packet set value {}
data modify storage gosh_protocol:call packet.scene set from storage gosh_chapter:work target.scene
function gosh_chapter:internal/call/spawn/prepare_scene
data modify storage gosh_protocol:call result set value {ok:0b,reason:"prepare_failed"}
execute unless data storage gosh_chapter:work res{ok:1b} run data modify storage gosh_protocol:call result.detail set from storage gosh_chapter:work res
execute unless data storage gosh_chapter:work res{ok:1b} run return 0
execute unless data storage gosh_chapter:work res.round run return 0
execute unless data storage gosh_chapter:work res.clear_epoch run return 0
execute store result score #round gosh.ch.tmp run data get storage gosh_chapter:work res.round
scoreboard players add #round gosh.ch.tmp 1
data modify storage gosh_chapter:work visit set value {visited:1b}
execute store result storage gosh_chapter:work visit.round int 1 run scoreboard players get #round gosh.ch.tmp
data modify storage gosh_chapter:work visit.clear_epoch set from storage gosh_chapter:work res.clear_epoch
data modify storage gosh_chapter:work visit.op set from storage gosh_chapter:state next_op
execute store result score #op gosh.ch.tmp run data get storage gosh_chapter:state next_op
scoreboard players add #op gosh.ch.tmp 1
execute store result storage gosh_chapter:state next_op int 1 run scoreboard players get #op gosh.ch.tmp
