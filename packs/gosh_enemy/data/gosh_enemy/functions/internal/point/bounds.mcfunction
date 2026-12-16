function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/zone
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute unless dimension minecraft:overworld run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_dimension"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/point/capture
execute unless data storage gosh_enemy:runtime corner.pos[2] run data modify storage gosh_enemy:work out set value {ok:0b,reason:"missing_corner"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:runtime corner.scene
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.scene
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"wrong_corner"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:runtime corner.zone
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.zone
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"wrong_corner"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work box set value {min:[0,0,0],max:[0,0,0]}
execute store result score #a0 gosh.en.tmp run data get storage gosh_enemy:runtime corner.pos[0]
execute store result score #b0 gosh.en.tmp run data get storage gosh_enemy:work here.pos[0]
execute if score #a0 gosh.en.tmp > #b0 gosh.en.tmp run scoreboard players operation #a0 gosh.en.tmp >< #b0 gosh.en.tmp
execute if score #a0 gosh.en.tmp = #b0 gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"empty_bounds"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work box.min[0] int 1 run scoreboard players get #a0 gosh.en.tmp
execute store result storage gosh_enemy:work box.max[0] int 1 run scoreboard players get #b0 gosh.en.tmp
execute store result score #a1 gosh.en.tmp run data get storage gosh_enemy:runtime corner.pos[1]
execute store result score #b1 gosh.en.tmp run data get storage gosh_enemy:work here.pos[1]
execute if score #a1 gosh.en.tmp > #b1 gosh.en.tmp run scoreboard players operation #a1 gosh.en.tmp >< #b1 gosh.en.tmp
execute if score #a1 gosh.en.tmp = #b1 gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"empty_bounds"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work box.min[1] int 1 run scoreboard players get #a1 gosh.en.tmp
execute store result storage gosh_enemy:work box.max[1] int 1 run scoreboard players get #b1 gosh.en.tmp
execute store result score #a2 gosh.en.tmp run data get storage gosh_enemy:runtime corner.pos[2]
execute store result score #b2 gosh.en.tmp run data get storage gosh_enemy:work here.pos[2]
execute if score #a2 gosh.en.tmp > #b2 gosh.en.tmp run scoreboard players operation #a2 gosh.en.tmp >< #b2 gosh.en.tmp
execute if score #a2 gosh.en.tmp = #b2 gosh.en.tmp run data modify storage gosh_enemy:work out set value {ok:0b,reason:"empty_bounds"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute store result storage gosh_enemy:work box.min[2] int 1 run scoreboard players get #a2 gosh.en.tmp
execute store result storage gosh_enemy:work box.max[2] int 1 run scoreboard players get #b2 gosh.en.tmp
execute unless data storage gosh_enemy:work req{append:1b} run data modify storage gosh_enemy:work z.bounds set value []
data modify storage gosh_enemy:work z.bounds append from storage gosh_enemy:work box
data modify storage gosh_enemy:work out.bounds set from storage gosh_enemy:work z.bounds
data modify storage gosh_enemy:work out.conflicts set value []
execute if data storage gosh_enemy:state scenes.test_a.zones.main.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"main"} run data modify storage gosh_enemy:work other set value {scene:"test_a",zone:"main"}
execute if data storage gosh_enemy:state scenes.test_a.zones.main.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"main"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_a.zones.main.bounds
execute if data storage gosh_enemy:state scenes.test_a.zones.main.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"main"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.test_a.zones.upper.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"upper"} run data modify storage gosh_enemy:work other set value {scene:"test_a",zone:"upper"}
execute if data storage gosh_enemy:state scenes.test_a.zones.upper.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"upper"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_a.zones.upper.bounds
execute if data storage gosh_enemy:state scenes.test_a.zones.upper.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"upper"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.test_a.zones.lower.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"lower"} run data modify storage gosh_enemy:work other set value {scene:"test_a",zone:"lower"}
execute if data storage gosh_enemy:state scenes.test_a.zones.lower.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"lower"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_a.zones.lower.bounds
execute if data storage gosh_enemy:state scenes.test_a.zones.lower.bounds[0] unless data storage gosh_enemy:work req{scene:"test_a",zone:"lower"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.test_b.zones.main.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"main"} run data modify storage gosh_enemy:work other set value {scene:"test_b",zone:"main"}
execute if data storage gosh_enemy:state scenes.test_b.zones.main.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"main"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_b.zones.main.bounds
execute if data storage gosh_enemy:state scenes.test_b.zones.main.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"main"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.test_b.zones.upper.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"upper"} run data modify storage gosh_enemy:work other set value {scene:"test_b",zone:"upper"}
execute if data storage gosh_enemy:state scenes.test_b.zones.upper.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"upper"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_b.zones.upper.bounds
execute if data storage gosh_enemy:state scenes.test_b.zones.upper.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"upper"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.test_b.zones.lower.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"lower"} run data modify storage gosh_enemy:work other set value {scene:"test_b",zone:"lower"}
execute if data storage gosh_enemy:state scenes.test_b.zones.lower.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"lower"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.test_b.zones.lower.bounds
execute if data storage gosh_enemy:state scenes.test_b.zones.lower.bounds[0] unless data storage gosh_enemy:work req{scene:"test_b",zone:"lower"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.s1.zones."1a".bounds[0] unless data storage gosh_enemy:work req{scene:"s1",zone:"1a"} run data modify storage gosh_enemy:work other set value {scene:"s1",zone:"1a"}
execute if data storage gosh_enemy:state scenes.s1.zones."1a".bounds[0] unless data storage gosh_enemy:work req{scene:"s1",zone:"1a"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.s1.zones."1a".bounds
execute if data storage gosh_enemy:state scenes.s1.zones."1a".bounds[0] unless data storage gosh_enemy:work req{scene:"s1",zone:"1a"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:state scenes.s1.zones."1b".bounds[0] unless data storage gosh_enemy:work req{scene:"s1",zone:"1b"} run data modify storage gosh_enemy:work other set value {scene:"s1",zone:"1b"}
execute if data storage gosh_enemy:state scenes.s1.zones."1b".bounds[0] unless data storage gosh_enemy:work req{scene:"s1",zone:"1b"} run data modify storage gosh_enemy:work boxes set from storage gosh_enemy:state scenes.s1.zones."1b".bounds
execute if data storage gosh_enemy:state scenes.s1.zones."1b".bounds[0] unless data storage gosh_enemy:work req{scene:"s1",zone:"1b"} run function gosh_enemy:internal/point/overlap
execute if data storage gosh_enemy:work out.conflicts[0] run data modify storage gosh_enemy:work out.warning set value "ambiguous_zone"
function gosh_enemy:internal/point/save
