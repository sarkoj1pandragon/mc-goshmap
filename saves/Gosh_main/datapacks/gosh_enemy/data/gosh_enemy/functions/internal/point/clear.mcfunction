function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req.kind unless data storage gosh_enemy:work req{kind:"points"} unless data storage gosh_enemy:work req{kind:"entrances"} unless data storage gosh_enemy:work req{kind:"all"} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_kind"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless data storage gosh_enemy:work req{kind:"points"} run data modify storage gosh_enemy:work z.entrances set value []
execute unless data storage gosh_enemy:work req{kind:"entrances"} run data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.points
execute unless data storage gosh_enemy:work req{kind:"entrances"} run data modify storage gosh_enemy:work z.points set value []
execute unless data storage gosh_enemy:work req{kind:"entrances"} if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/keep
execute store result storage gosh_enemy:work out.remaining int 1 run data get storage gosh_enemy:work z.points
function gosh_enemy:internal/point/save
