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
function gosh_enemy:internal/tune/check_capacity
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:state tuning.cap_normal set from storage gosh_enemy:work settings.cap_normal
data modify storage gosh_enemy:work out.cap_normal set from storage gosh_enemy:work settings.cap_normal
data modify storage gosh_enemy:state tuning.cap_alarm set from storage gosh_enemy:work settings.cap_alarm
data modify storage gosh_enemy:work out.cap_alarm set from storage gosh_enemy:work settings.cap_alarm
