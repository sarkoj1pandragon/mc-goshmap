data modify storage gosh_enemy:work op set value "stop"
function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req.zone run function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work s{stopped:1b} run data modify storage gosh_enemy:work out.reason set value "already_stopped"
execute if data storage gosh_enemy:work s{stopped:1b} run return 0
execute if score #epoch gosh.en.tmp matches 2147483647 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"epoch_limit"}
execute if score #epoch gosh.en.tmp matches -1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"epoch_limit"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
scoreboard players add #epoch gosh.en.tmp 1
execute store result storage gosh_enemy:work s.clear_epoch int 1 run scoreboard players get #epoch gosh.en.tmp
data modify storage gosh_enemy:work s.cleared set value 1b
data modify storage gosh_enemy:work s.stopped set value 1b
function gosh_enemy:internal/invalidate
data modify storage gosh_enemy:work out.reason set value "stopped"
