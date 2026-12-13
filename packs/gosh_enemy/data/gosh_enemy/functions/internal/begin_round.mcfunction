function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/round_number
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if score #target gosh.en.tmp < #round gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"stale_round"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if score #target gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work out.reason set value "already_current"
execute if score #target gosh.en.tmp = #round gosh.en.tmp run return 0
scoreboard players add #round gosh.en.tmp 1
execute unless score #target gosh.en.tmp = #round gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"round_gap"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req.spawn_now unless data storage gosh_enemy:work req{spawn_now:0b} unless data storage gosh_enemy:work req{spawn_now:1b} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_spawn_now"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req{spawn_now:1b} run function gosh_enemy:internal/zone
execute if data storage gosh_enemy:work req.zone run function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work s.active_round set from storage gosh_enemy:work req.round
data modify storage gosh_enemy:work s.clear_epoch set value 0
data modify storage gosh_enemy:work s.cleared set value 0b
data modify storage gosh_enemy:work s.stopped set value 0b
scoreboard players set #epoch gosh.en.tmp 0
function gosh_enemy:internal/invalidate
execute if data storage gosh_enemy:work req{spawn_now:1b} run function gosh_enemy:internal/advance_spawn
data modify storage gosh_enemy:work out.reason set value "advanced"
