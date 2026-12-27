# 先清空草稿。配置函数缺失、解析失败或内容不完整时，不覆盖上一次成功加载的整份数值。
data remove storage gosh_enemy:config draft
data modify storage gosh_enemy:config issue set value {scope:"config/enemy_stats",field:"无法读取配置"}
function gosh_enemy:config/enemy_stats
execute if data storage gosh_enemy:config draft run data modify storage gosh_enemy:config issue.scope set value "global"
execute if data storage gosh_enemy:config draft run function gosh_enemy:internal/config/validate
data remove storage gosh_enemy:config draft
data remove storage gosh_enemy:config row
data remove storage gosh_enemy:config cmp
data remove storage gosh_enemy:runtime info.config_error
execute if data storage gosh_enemy:config issue run data modify storage gosh_enemy:runtime info.config_error set from storage gosh_enemy:config issue
execute if data storage gosh_enemy:config issue run tellraw @a [{"text":"[敌人数值] 新配置未应用，请检查 ","color":"red"},{"nbt":"issue","storage":"gosh_enemy:config"},{"text":"。用 /function gosh_enemy:api/stats 查看状态。"}]
execute unless data storage gosh_enemy:config active run return 0

# 重新启用或重载时清除临时调参，不修改成员、点位、场景进度或模板登记。
data modify storage gosh_enemy:state tuning set from storage gosh_enemy:config active.global
# 升级时若新配置被拒，只给运行值补缺，不改最后一次有效配置。
execute unless data storage gosh_enemy:state tuning.alert_sight run data modify storage gosh_enemy:state tuning.alert_sight set value 24
execute unless data storage gosh_enemy:state tuning.high_sight run data modify storage gosh_enemy:state tuning.high_sight set value 24
execute unless data storage gosh_enemy:state tuning.high_alert_sight run data modify storage gosh_enemy:state tuning.high_alert_sight set value 32
execute unless data storage gosh_enemy:state tuning.ambush_sight run data modify storage gosh_enemy:state tuning.ambush_sight set value 8
data modify storage gosh_enemy:state tuning.test_roles set value {}
data modify storage gosh_enemy:state tuning.actor_overrides set value {}
data modify storage gosh_enemy:runtime defaults.sight set from storage gosh_enemy:config active.global.sight
execute unless data storage gosh_enemy:config active.actors.RS-01{sight:0} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-01.sight set from storage gosh_enemy:config active.actors.RS-01.sight
execute unless data storage gosh_enemy:config active.actors.RS-10{sight:0} run data modify storage gosh_enemy:state tuning.actor_overrides.RS-10.sight set from storage gosh_enemy:config active.actors.RS-10.sight
