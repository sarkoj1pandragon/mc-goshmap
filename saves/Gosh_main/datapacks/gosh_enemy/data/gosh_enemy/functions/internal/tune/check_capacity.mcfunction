# 只检查候选上限。调试与配置重载共用同一套在场和预留名额规则。
data modify storage gosh_enemy:work settings set from storage gosh_enemy:work limits
data modify storage gosh_enemy:work s set from storage gosh_enemy:state scenes.test_a
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
function gosh_enemy:internal/counts
data modify storage gosh_enemy:work limits set from storage gosh_enemy:work settings
function gosh_enemy:internal/capacity
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"cap_conflict"}
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out.scene set value "test_a"
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work s set from storage gosh_enemy:state scenes.test_b
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
function gosh_enemy:internal/counts
data modify storage gosh_enemy:work limits set from storage gosh_enemy:work settings
function gosh_enemy:internal/capacity
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"cap_conflict"}
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out.scene set value "test_b"
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work s set from storage gosh_enemy:state field
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
function gosh_enemy:internal/counts
data modify storage gosh_enemy:work limits set from storage gosh_enemy:work settings
function gosh_enemy:internal/capacity
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"cap_conflict"}
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out.scene set from storage gosh_enemy:work s.context.scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
