# 只读预检。新场景从第 0 轮开始，检查两区身份、编组和必需名额。
function gosh_spawn:internal/scene
data modify storage gosh_spawn:work out set value {ok:0b,reason:"invalid_scene"}
execute unless data storage gosh_spawn:work scene run return 0
data modify storage gosh_spawn:work out set value {ok:0b,reason:"missing_enemy"}
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run return 0
data modify storage gosh_spawn:work out set value {ok:1b}
execute if data storage gosh_spawn:work req{scene:"s1"} run function gosh_spawn:internal/config/1b/required
execute if data storage gosh_spawn:work req{scene:"s2"} run function gosh_spawn:internal/config/2b/required
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
data modify storage gosh_spawn:work zones set value []
execute if data storage gosh_spawn:work req{scene:"s1"} run data modify storage gosh_spawn:work zones append from storage gosh_spawn:runtime zones."1a"
execute if data storage gosh_spawn:work req{scene:"s1"} run data modify storage gosh_spawn:work zones append from storage gosh_spawn:runtime zones."1b"
execute if data storage gosh_spawn:work req{scene:"s2"} run data modify storage gosh_spawn:work zones append from storage gosh_spawn:runtime zones."2a"
execute if data storage gosh_spawn:work req{scene:"s2"} run data modify storage gosh_spawn:work zones append from storage gosh_spawn:runtime zones."2b"
execute unless data storage gosh_spawn:work zones[1] run data modify storage gosh_spawn:work out set value {ok:0b,reason:"missing_zone"}
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
scoreboard players set #must gosh.sp.tmp 0
data modify storage gosh_spawn:work points set from storage gosh_spawn:work zones[0].points
data modify storage gosh_spawn:work points append from storage gosh_spawn:work zones[1].points[]
execute if data storage gosh_spawn:work points[0] run function gosh_spawn:internal/config/check
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
function gosh_spawn:internal/config/validate
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
data remove storage gosh_spawn:work zones[0]
function gosh_spawn:internal/config/validate
execute unless data storage gosh_spawn:work out{ok:1b} run return 0
data modify storage gosh_spawn:work external set from storage gosh_spawn:work res
# 迁移时优先核对 Enemy 的已提交轮号，不能把旧进度覆盖成零。
execute if data storage gosh_spawn:work req{scene:"s1"} if data storage gosh_spawn:work external.context{scene:"s1"} run function gosh_spawn:internal/config/reconcile
execute if data storage gosh_spawn:work req{scene:"s2"} if data storage gosh_spawn:work external.context{scene:"s2"} run function gosh_spawn:internal/config/reconcile
data modify storage gosh_spawn:work out.scene set from storage gosh_spawn:work req.scene
data modify storage gosh_spawn:work out.round set from storage gosh_spawn:work scene.round
data modify storage gosh_spawn:work out.clear_epoch set from storage gosh_spawn:work scene.clear_epoch
execute store result storage gosh_spawn:work out.must int 1 run scoreboard players get #must gosh.sp.tmp
