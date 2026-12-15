function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless data storage gosh_enemy:work req.id run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_point"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work req{id:""} run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_point"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless dimension minecraft:overworld run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_dimension"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/point/capture
data modify storage gosh_enemy:work unit set from storage gosh_enemy:work here
data modify storage gosh_enemy:work unit.id set from storage gosh_enemy:work req.id
data modify storage gosh_enemy:work kind set value "entrance"
scoreboard players set #found gosh.en.tmp 0
data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.points
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/find
execute if score #found gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"id_conflict"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.entrances
data modify storage gosh_enemy:work edited set value []
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/upsert
execute if score #found gosh.en.tmp matches 0 run data modify storage gosh_enemy:work edited append from storage gosh_enemy:work unit
data modify storage gosh_enemy:work z.entrances set from storage gosh_enemy:work edited
data modify storage gosh_enemy:work out.record set from storage gosh_enemy:work unit
function gosh_enemy:internal/point/save
