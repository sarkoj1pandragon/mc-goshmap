data modify storage gosh_enemy:work req set value {scene:"test_a"}
function gosh_enemy:internal/scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
execute if data storage gosh_enemy:work s.members[0] run data modify storage gosh_enemy:work out set value {ok:0b,reason:"occupied"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work list set value []
data modify storage gosh_enemy:work list append from storage gosh_enemy:work s.zones.main.points[]
data modify storage gosh_enemy:work list append from storage gosh_enemy:work s.zones.upper.points[]
data modify storage gosh_enemy:work list append from storage gosh_enemy:work s.zones.lower.points[]
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/test/check_unused
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work s.zones set value {upper:{bounds:[{min:[150,4,-30],max:[211,16,31]}],trigger_center:[180d,8d,0d],trigger_radius:28,leash_radius:24,entrances:[{id:"west",pos:[160.5d,8d,0.5d]},{id:"east",pos:[200.5d,8d,0.5d]}],points:[{id:"p1",pos:[186.5d,8d,-7.5d],rot:[90f,0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p2",pos:[186.5d,8d,-3.5d],rot:[90f,0f],test_role:"smg",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"p3",pos:[186.5d,8d,0.5d],rot:[90f,0f],test_role:"heavy",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p4",pos:[186.5d,8d,4.5d],rot:[90f,0f],test_role:"lt",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p5",pos:[186.5d,8d,8.5d],rot:[90f,0f],test_role:"sentry",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"p6",pos:[190.5d,8d,-7.5d],rot:[90f,0f],test_role:"smg",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p7",pos:[190.5d,8d,-3.5d],rot:[90f,0f],test_role:"heavy",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p8",pos:[190.5d,8d,0.5d],rot:[90f,0f],test_role:"lt",post:"hold",required:0b,special_drop:"",spawned_round:0},{id:"p9",pos:[190.5d,8d,4.5d],rot:[90f,0f],test_role:"sentry",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p10",pos:[190.5d,8d,8.5d],rot:[90f,0f],test_role:"smg",post:"guard",required:0b,special_drop:"",spawned_round:0}]},lower:{bounds:[{min:[150,-4,-30],max:[211,4,31]}],trigger_center:[180d,0d,0d],trigger_radius:28,leash_radius:24,entrances:[{id:"west",pos:[160.5d,0d,0.5d]},{id:"east",pos:[200.5d,0d,0.5d]}],points:[{id:"p1",pos:[186.5d,0d,-7.5d],rot:[90f,0f],test_role:"sentry",post:"guard",required:1b,special_drop:"",spawned_round:0},{id:"p2",pos:[186.5d,0d,-3.5d],rot:[90f,0f],test_role:"smg",post:"hold",required:1b,special_drop:"",spawned_round:0},{id:"p3",pos:[186.5d,0d,0.5d],rot:[90f,0f],test_role:"heavy",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p4",pos:[186.5d,0d,4.5d],rot:[90f,0f],test_role:"lt",post:"guard",required:0b,special_drop:"",spawned_round:0},{id:"p5",pos:[186.5d,0d,8.5d],rot:[90f,0f],test_role:"sentry",post:"hold",required:0b,special_drop:"",spawned_round:0}]}}
data modify storage gosh_enemy:work s.required_points set value [{zone:"lower",point_id:"p1"},{zone:"lower",point_id:"p2"}]
data modify storage gosh_enemy:work s.wave set value [{test_role:"smg",post:"roam"},{test_role:"smg",post:"roam"},{test_role:"heavy",post:"roam"}]
function gosh_enemy:internal/counts
execute if score #conflict gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"cap_conflict"}
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/commit
data modify storage gosh_enemy:work out.reason set value "configured"
tellraw @s {"text":"[gosh_enemy] 已配置 A · 上层 10 点 / 下层 5 点，未开轮或建造。","color":"green"}
