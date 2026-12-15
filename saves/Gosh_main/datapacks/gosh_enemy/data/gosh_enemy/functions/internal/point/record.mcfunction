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
data modify storage gosh_enemy:work kind set value "point"
data modify storage gosh_enemy:work unit.spawned_round set value 0
data modify storage gosh_enemy:work unit.required set value 0b
data modify storage gosh_enemy:work unit.special_drop set value ""
data modify storage gosh_enemy:work unit.required set from storage gosh_enemy:work req.required
data modify storage gosh_enemy:work unit.special_drop set from storage gosh_enemy:work req.special_drop
data modify storage gosh_enemy:work unit.actor_id set from storage gosh_enemy:work req.actor_id
data modify storage gosh_enemy:work unit.test_role set from storage gosh_enemy:work req.test_role
data modify storage gosh_enemy:work unit.post set from storage gosh_enemy:work req.post
function gosh_enemy:internal/identity/read
function gosh_enemy:internal/spawn/shape
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_point"}
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work fail
execute if data storage gosh_enemy:work fail run data modify storage gosh_enemy:work out.point_id set from storage gosh_enemy:work unit.id
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
scoreboard players set #found gosh.en.tmp 0
data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.entrances
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/find
execute if score #found gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"id_conflict"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work list set from storage gosh_enemy:work z.points
data modify storage gosh_enemy:work edited set value []
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/point/upsert
execute if score #found gosh.en.tmp matches 0 run data modify storage gosh_enemy:work edited append from storage gosh_enemy:work unit
data modify storage gosh_enemy:work z.points set from storage gosh_enemy:work edited
data modify storage gosh_enemy:work out.record set from storage gosh_enemy:work unit
function gosh_enemy:internal/point/save
