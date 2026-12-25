# 上界不含。活动中心只用于超距拉回。
data modify storage gosh_spawn:runtime zones."1b" set value {scene:"s1",zone:"1b",mode:"enter",bounds:[{min:[-46,-15,-514],max:[20,-4,-417]}],anchor:{trigger_center:[0.0d,-11.0d,-475.0d],leash_radius:44},points:[]}
data modify storage gosh_spawn:runtime zones."1b".entrances set value [{id:"cellar_stair",pos:[-12.5d,-8.0d,-502.5d]},{id:"sort_north",pos:[5.5d,-11.0d,-481.5d]}]
data modify storage gosh_spawn:runtime zones."1b".wave set value [{actor_id:"RS-03",post:"roam"},{actor_id:"RS-03",post:"roam"},{actor_id:"RS-04",post:"guard"}]
# 旧标牌给出的闭区间转换为半开区间。
data modify storage gosh_spawn:runtime zones."1b".gate set value [{min:[-15,-9,-507],max:[-9,-5,-500]}]
function gosh_spawn:internal/config/1b/s1b_cellar
function gosh_spawn:internal/config/1b/s1b_sort_floor
function gosh_spawn:internal/config/1b/s1b_sort_catwalk
function gosh_spawn:internal/config/1b/trade_white
function gosh_spawn:internal/config/1b/trade_cuff
function gosh_spawn:internal/config/1b/s1b_new_b016d967b61d
function gosh_spawn:internal/config/1b/s1b_new_e08a4ff67474
