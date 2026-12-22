# 上界不含。活动中心只用于超距拉回。
data modify storage gosh_spawn:runtime zones."1a" set value {scene:"s1",zone:"1a",mode:"enter",bounds:[{min:[-72,-4,-530],max:[73,28,-355]}],anchor:{trigger_center:[0.5d,0.0d,-424.5d],leash_radius:106},points:[]}
data modify storage gosh_spawn:runtime zones."1a".entrances set value [{id:"west",pos:[-65.5d,0.0d,-392.5d]},{id:"east",pos:[66.5d,0.0d,-392.5d]}]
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
