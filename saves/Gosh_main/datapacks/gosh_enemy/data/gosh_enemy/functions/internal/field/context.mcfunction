data modify storage gosh_enemy:work out set value {ok:0b,reason:"stale_context"}
execute if data storage gosh_enemy:state field.legacy run return 0
execute if data storage gosh_enemy:state field{stopped:1b} run return 0
execute unless data storage gosh_enemy:work req.context.zone_epoch run return 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:state field.context
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context
execute if score #diff gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:work s set from storage gosh_enemy:state field
data modify storage gosh_enemy:work req.scene set from storage gosh_enemy:work s.context.scene
data modify storage gosh_enemy:work req.zone set from storage gosh_enemy:work s.context.zone
data modify storage gosh_enemy:work req.round set from storage gosh_enemy:work s.context.round
data modify storage gosh_enemy:work req.clear_epoch set from storage gosh_enemy:work s.context.clear_epoch
scoreboard players set #scene gosh.en.tmp 3
execute store result score #zone gosh.en.tmp run data get storage gosh_enemy:work s.context.zone_epoch
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:work s.clear_epoch
data modify storage gosh_enemy:work out set value {ok:1b,errors:[],deferred:[]}
function gosh_enemy:internal/info
data modify storage gosh_enemy:work out.context set from storage gosh_enemy:work s.context
