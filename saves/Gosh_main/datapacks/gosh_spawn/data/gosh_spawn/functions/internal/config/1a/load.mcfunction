# 上界不含。活动中心只用于超距拉回。
data modify storage gosh_spawn:runtime zones."1a" set value {scene:"s1",zone:"1a",mode:"enter",bounds:[{min:[-72,-4,-530],max:[73,28,-355]}],anchor:{trigger_center:[0.5d,0.0d,-424.5d],leash_radius:106},points:[]}
# 从两辆货车的内侧进入，避开车厢和路障。
data modify storage gosh_spawn:runtime zones."1a".entrances set value [{id:"west",pos:[-53.5d,0.0d,-391.5d]},{id:"east",pos:[53.5d,0.0d,-391.5d]},{id:"west_flank",pos:[-53.5d,0.0d,-387.5d]}]
data modify storage gosh_spawn:runtime zones."1a".wave set value [{actor_id:"RS-03",post:"roam"},{actor_id:"RS-03",post:"roam"},{actor_id:"RS-04",post:"guard"}]
function gosh_spawn:internal/config/1a/s1a_smoke_w
function gosh_spawn:internal/config/1a/s1a_smoke_e
function gosh_spawn:internal/config/1a/s1a_coyote
function gosh_spawn:internal/config/1a/s1a_rye
function gosh_spawn:internal/config/1a/s1a_double
function gosh_spawn:internal/config/1a/s1a_static_w
function gosh_spawn:internal/config/1a/s1a_static_e
function gosh_spawn:internal/config/1a/s1a_spider
function gosh_spawn:internal/config/1a/s1a_yard2_w
function gosh_spawn:internal/config/1a/s1a_yard2_high
function gosh_spawn:internal/config/1a/s1a_yard2_gate
function gosh_spawn:internal/config/1a/s1a_new_efe34924e28e
function gosh_spawn:internal/config/1a/s1a_new_5c9a5297220a
function gosh_spawn:internal/config/1a/s1a_new_824103056087
function gosh_spawn:internal/config/1a/s1a_new_a4904cacec90
function gosh_spawn:internal/config/1a/s1a_new_94179b5eb32f
function gosh_spawn:internal/config/1a/s1a_new_717d12a37829
function gosh_spawn:internal/config/1a/s1a_new_0c9537e7ec05
function gosh_spawn:internal/config/1a/s1a_new_06ed0d5d000a
function gosh_spawn:internal/config/1a/s1a_new_48c08cc34483
function gosh_spawn:internal/config/1a/s1a_new_19c9e74ec064
function gosh_spawn:internal/config/1a/s1a_new_26aa0bd7c1ef
function gosh_spawn:internal/config/1a/s1a_new_9430c50448eb
function gosh_spawn:internal/config/1a/s1a_new_6f5d48dbada2
