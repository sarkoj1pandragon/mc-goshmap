# 上界不含。活动中心只用于超距拉回。
data modify storage gosh_spawn:runtime zones."2a" set value {scene:"s2",zone:"2a",mode:"enter",bounds:[{min:[348,-2,-19],max:[453,14,46]},{min:[350,-2,-39],max:[372,12,-19]},{min:[429,-2,-39],max:[450,12,-19]}],anchor:{trigger_center:[396.0d,0.0d,0.0d],leash_radius:52},points:[]}
data modify storage gosh_spawn:runtime zones."2a".entrances set value [{id:"west",pos:[360.5d,0.0d,14.5d]},{id:"east",pos:[442.5d,0.0d,8.5d]},{id:"gate",pos:[400.5d,0.0d,10.5d]}]
data modify storage gosh_spawn:runtime zones."2a".wave set value [{actor_id:"RS-11",post:"roam"},{actor_id:"RS-11",post:"roam"},{actor_id:"RS-10",post:"guard"}]
function gosh_spawn:internal/config/2a/s2a_gate
function gosh_spawn:internal/config/2a/s2a_fence_w
function gosh_spawn:internal/config/2a/s2a_fence_e
function gosh_spawn:internal/config/2a/s2a_sparky
function gosh_spawn:internal/config/2a/s2a_dock_e
function gosh_spawn:internal/config/2a/s2a_new_d456f5ecb76b
function gosh_spawn:internal/config/2a/s2a_new_1350e48173d4
