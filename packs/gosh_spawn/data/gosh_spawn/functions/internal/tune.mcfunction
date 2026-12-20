# {} 查询默认值。带 zone / point_id 则按作用域查询；set 与 reset 不能混用。
data modify storage gosh_spawn:work out set value {ok:0b,reason:"invalid_settings"}
execute if data storage gosh_spawn:work req.reset unless data storage gosh_spawn:work req{reset:1b} run return 0
execute if data storage gosh_spawn:work req.reset if data storage gosh_spawn:work req.distance run return 0
execute if data storage gosh_spawn:work req.reset if data storage gosh_spawn:work req.bounds run return 0
execute if data storage gosh_spawn:work req.point_id unless data storage gosh_spawn:work req.zone run return 0
execute if data storage gosh_spawn:work req.bounds unless data storage gosh_spawn:work req.zone run return 0
execute if data storage gosh_spawn:work req.bounds if data storage gosh_spawn:work req.point_id run return 0
execute if data storage gosh_spawn:work req.distance run function gosh_spawn:internal/settings/number
execute if data storage gosh_spawn:work req.distance unless score #valid gosh.sp.tmp matches 1 run return 0
execute if data storage gosh_spawn:work req.bounds run function gosh_spawn:internal/settings/boxes
execute if data storage gosh_spawn:work req.bounds unless score #valid gosh.sp.tmp matches 1 run return 0
execute unless data storage gosh_spawn:work req.zone run function gosh_spawn:internal/settings/default
execute unless data storage gosh_spawn:work req.zone run return 0
function gosh_spawn:internal/zone
execute unless data storage gosh_spawn:work z run return 0
execute if data storage gosh_spawn:work req.distance unless data storage gosh_spawn:work z{mode:"distance"} run return 0
execute if data storage gosh_spawn:work req.point_id unless data storage gosh_spawn:work z{mode:"distance"} run return 0
execute if data storage gosh_spawn:work req.point_id run function gosh_spawn:internal/settings/lookup
execute if data storage gosh_spawn:work req.point_id unless data storage gosh_spawn:work point run return 0
execute if data storage gosh_spawn:work req.point_id run function gosh_spawn:internal/settings/effective
execute if data storage gosh_spawn:work req.reset run data modify storage gosh_spawn:state overrides set from storage gosh_spawn:work kept
execute if data storage gosh_spawn:work req.distance run function gosh_spawn:internal/settings/save
execute unless data storage gosh_spawn:work req.distance if data storage gosh_spawn:work req.bounds run function gosh_spawn:internal/settings/save
function gosh_spawn:internal/zone
data modify storage gosh_spawn:work out set value {ok:1b}
data modify storage gosh_spawn:work out.zone set from storage gosh_spawn:work z.zone
data modify storage gosh_spawn:work out.mode set from storage gosh_spawn:work z.mode
data modify storage gosh_spawn:work out.bounds set from storage gosh_spawn:work z.bounds
data modify storage gosh_spawn:work out.distance set from storage gosh_spawn:work z.distance
data modify storage gosh_spawn:work out.source set from storage gosh_spawn:work z.source
execute if data storage gosh_spawn:work z{mode:"enter"} run data remove storage gosh_spawn:work out.distance
execute if data storage gosh_spawn:work z{mode:"enter"} run data remove storage gosh_spawn:work out.source
execute if data storage gosh_spawn:work req.point_id run function gosh_spawn:internal/settings/effective
execute if data storage gosh_spawn:work req.point_id run data modify storage gosh_spawn:work out merge from storage gosh_spawn:work effective
execute if data storage gosh_spawn:work req.point_id run data modify storage gosh_spawn:work out.point_id set from storage gosh_spawn:work point.id
