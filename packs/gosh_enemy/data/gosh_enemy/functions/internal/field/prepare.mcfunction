# 只校验本次给的模板、站位、坐标和波次，不把地图配置写入 Enemy。
data modify storage gosh_enemy:work out set value {ok:0b,reason:"missing_config",errors:[]}
execute unless data storage gosh_enemy:work req.points[0] run return 0
execute unless data storage gosh_enemy:work req.entrances[0] run return 0
execute unless data storage gosh_enemy:work req.wave[0] run return 0
data modify storage gosh_enemy:work queue set from storage gosh_enemy:work req.points
function gosh_enemy:internal/validate/point
data modify storage gosh_enemy:work doors set from storage gosh_enemy:work req.entrances
function gosh_enemy:internal/validate/doors
data modify storage gosh_enemy:work z set value {}
data modify storage gosh_enemy:work z.wave set from storage gosh_enemy:work req.wave
function gosh_enemy:internal/wave/check
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work out.errors[0].reason
execute if data storage gosh_enemy:work out.errors[0] run return 0
execute store result score #nc gosh.en.tmp run data get storage gosh_enemy:state tuning.cap_normal
execute store result score #must gosh.en.tmp run data get storage gosh_enemy:work req.must
execute if score #must gosh.en.tmp > #nc gosh.en.tmp run data modify storage gosh_enemy:work out.reason set value "cap_conflict"
execute if score #must gosh.en.tmp > #nc gosh.en.tmp run return 0
function gosh_enemy:internal/field/query
