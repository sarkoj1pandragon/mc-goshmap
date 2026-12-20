data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work limits set from storage gosh_enemy:state tuning
data modify storage gosh_enemy:work limits.cap_normal set from storage gosh_enemy:work req.cap_normal
execute store result score #v gosh.en.tmp run data get storage gosh_enemy:work limits.cap_normal 1
execute unless score #v gosh.en.tmp matches 0..1024 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_cap"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work limits.cap_normal
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_cap"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work limits.cap_alarm set from storage gosh_enemy:work req.cap_alarm
execute store result score #v gosh.en.tmp run data get storage gosh_enemy:work limits.cap_alarm 1
execute unless score #v gosh.en.tmp matches 0..1024 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_cap"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work limits.cap_alarm
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_cap"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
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
data modify storage gosh_enemy:state tuning.cap_normal set from storage gosh_enemy:work settings.cap_normal
data modify storage gosh_enemy:work out.cap_normal set from storage gosh_enemy:work settings.cap_normal
data modify storage gosh_enemy:state tuning.cap_alarm set from storage gosh_enemy:work settings.cap_alarm
data modify storage gosh_enemy:work out.cap_alarm set from storage gosh_enemy:work settings.cap_alarm
