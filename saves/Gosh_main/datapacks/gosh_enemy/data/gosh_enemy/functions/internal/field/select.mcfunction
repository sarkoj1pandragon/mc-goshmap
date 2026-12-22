# expected 与旧现场比较。回执丢失时同一 context 可重放，不能再次清退。
data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_context"}
execute unless data storage gosh_enemy:work req.context.scene run return 0
execute unless data storage gosh_enemy:work req.context.zone run return 0
execute if data storage gosh_enemy:work req.context{scene:"test_a"} run return 0
execute if data storage gosh_enemy:work req.context{scene:"test_b"} run return 0
execute unless data storage gosh_enemy:work req.context.run_id run return 0
execute unless data storage gosh_enemy:work req.context.clear_epoch run return 0
execute unless data storage gosh_enemy:work req.context.zone_epoch run return 0
execute unless data storage gosh_enemy:work req.expected.zone_epoch run return 0
execute unless data storage gosh_enemy:work req.must run return 0
execute unless data storage gosh_enemy:work req.context{zone:"off"} unless data storage gosh_enemy:work req.anchor.trigger_center[2] run return 0
execute unless data storage gosh_enemy:work req.context{zone:"off"} unless data storage gosh_enemy:work req.anchor.leash_radius run return 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:state field.context
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context
execute if score #diff gosh.en.tmp matches 0 run function gosh_enemy:internal/field/query
execute if score #diff gosh.en.tmp matches 0 run return 0
data modify storage gosh_enemy:work out.reason set value "stale_context"
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:state field.context
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.expected
execute if score #diff gosh.en.tmp matches 1 run return 0
execute store result score #prev gosh.en.tmp run data get storage gosh_enemy:state field.context.zone_epoch
scoreboard players add #prev gosh.en.tmp 1
execute store result score #zone gosh.en.tmp run data get storage gosh_enemy:work req.context.zone_epoch
execute unless score #zone gosh.en.tmp matches 6.. run return 0
execute unless score #prev gosh.en.tmp = #zone gosh.en.tmp run return 0
data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work req.round set from storage gosh_enemy:work req.context.round
function gosh_enemy:internal/round_number
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work out set value {ok:0b,reason:"stale_round"}
data modify storage gosh_enemy:work s set value {code:3,consumed:[],members:[],reinforced_round:-1,power_cut_round:0,stopped:0b,cleared:0b}
scoreboard players set #different gosh.en.tmp 1
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.context.scene
execute if data storage gosh_enemy:state field.context.scene store success score #different gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:state field.context.scene
# 先查目标关的上次记录。跨关时仅在所有校验通过后提交账本交换。
data remove storage gosh_enemy:work prior
execute if score #different gosh.en.tmp matches 0 run data modify storage gosh_enemy:work prior set from storage gosh_enemy:state field
execute if score #different gosh.en.tmp matches 1 run function gosh_enemy:internal/field/switch_scene
scoreboard players set #old gosh.en.tmp 0
execute if data storage gosh_enemy:work prior.active_round store result score #old gosh.en.tmp run data get storage gosh_enemy:work prior.active_round
execute if score #target gosh.en.tmp < #old gosh.en.tmp run return 0
execute if score #target gosh.en.tmp = #old gosh.en.tmp run function gosh_enemy:internal/field/continue
execute if score #target gosh.en.tmp = #old gosh.en.tmp unless data storage gosh_enemy:work s.resume run return 0
data remove storage gosh_enemy:work s.resume
data modify storage gosh_enemy:work s.context set from storage gosh_enemy:work req.context
data modify storage gosh_enemy:work s.active_round set from storage gosh_enemy:work req.context.round
data modify storage gosh_enemy:work s.clear_epoch set from storage gosh_enemy:work req.context.clear_epoch
data modify storage gosh_enemy:work s.anchor set from storage gosh_enemy:work req.anchor
data modify storage gosh_enemy:work s.must set from storage gosh_enemy:work req.must
execute if data storage gosh_enemy:work req.context{zone:"off"} run data modify storage gosh_enemy:work s.stopped set value 1b
execute if score #different gosh.en.tmp matches 1 run data modify storage gosh_enemy:state inactive_scenes set from storage gosh_enemy:work inactive
data modify storage gosh_enemy:state field set from storage gosh_enemy:work s
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned,scores={gosh.en.scene=3}] at @s run function gosh_enemy:internal/entity/stale
function gosh_enemy:internal/field/query
