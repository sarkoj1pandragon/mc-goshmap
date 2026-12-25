# 上界不含。活动中心只用于超距拉回。
data modify storage gosh_spawn:runtime zones."2b" set value {scene:"s2",zone:"2b",mode:"enter",bounds:[{min:[372,-2,-78],max:[429,20,-19]},{min:[384,-2,-135],max:[417,14,-78]}],anchor:{trigger_center:[400.0d,0.0d,-48.0d],leash_radius:64},points:[]}
data modify storage gosh_spawn:runtime zones."2b".entrances set value [{id:"west",pos:[378.5d,0.0d,-71.5d]},{id:"east",pos:[422.5d,0.0d,-71.5d]}]
data modify storage gosh_spawn:runtime zones."2b".wave set value [{actor_id:"RS-14",post:"roam"},{actor_id:"RS-14",post:"roam"},{actor_id:"RS-10",post:"guard"}]
function gosh_spawn:internal/config/2b/s2b_lens
function gosh_spawn:internal/config/2b/s2b_ironclad_w
function gosh_spawn:internal/config/2b/s2b_ironclad_e
function gosh_spawn:internal/config/2b/s2b_catwalk_w
function gosh_spawn:internal/config/2b/s2b_vestibule
function gosh_spawn:internal/config/2b/s2b_butcher
function gosh_spawn:internal/config/2b/s2b_new_8296802c5740
function gosh_spawn:internal/config/2b/s2b_new_50bf556abf67
function gosh_spawn:internal/config/2b/s2b_new_de64134b76b3
function gosh_spawn:internal/config/2b/s2b_new_ea63e361fb89
function gosh_spawn:internal/config/2b/s2b_new_da022eab453f
function gosh_spawn:internal/config/2b/s2b_new_8f6a31891ca1
