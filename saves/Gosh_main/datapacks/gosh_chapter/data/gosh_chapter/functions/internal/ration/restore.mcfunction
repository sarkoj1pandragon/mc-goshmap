# 普通抵达和普通跳关不重置资源。仅真实重试、死亡菜单重开任务调用。
execute if data storage gosh_chapter:work jump{stage:0} run return 0
execute unless data storage gosh_chapter:work jump{mode:"retry"} unless data storage gosh_chapter:work jump{fresh:1b} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run return 0
function gosh_chapter:internal/ration/request
execute if data storage gosh_chapter:work ration{ok:1b} run return 0
# 背包满时先停掉旧片区。保留目标轮次，稍后直接用该轮次恢复，不再次传送或清场。
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run function gosh_chapter:internal/restart/stop_field
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} unless data storage gosh_chapter:work accepted run return 0
data modify storage gosh_chapter:work target.ration_wait set value 1b
data modify storage gosh_chapter:runtime previous_inv set from entity @s Inventory
tellraw @s {"text":"[配给] 暂停刷敌。请整理背包，腾出空位后自动补发。","color":"yellow"}
