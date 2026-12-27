# 普通跳关仅补差，死亡菜单和重试仍重建配装。返回 204 的完整初始化交给 jump/apply。
execute if data storage gosh_chapter:work jump{stage:0,fresh:1b} run return 0
execute if data storage gosh_chapter:work jump{stage:0,mode:"retry"} run return 0
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run return 0
execute if data storage gosh_chapter:work jump{mode:"debug"} unless data storage gosh_chapter:work jump{fresh:1b} run data modify storage gosh_chapter:work top_up set value "jump"
# 仅同局重试保留搜刮的备弹。死亡菜单从 CP-10 重开是新局，仍按标准重新发放。
execute if data storage gosh_chapter:work jump{mode:"retry"} run data modify storage gosh_chapter:work retry_supply set value 1b
function gosh_chapter:internal/ration/request
execute if data storage gosh_chapter:work ration{ok:1b} run return 0
# 背包满时先停掉旧片区。保留目标轮次，稍后直接用该轮次恢复，不再次传送或清场。
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run function gosh_chapter:internal/restart/stop_field
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} unless data storage gosh_chapter:work accepted run return 0
data modify storage gosh_chapter:work target.ration_wait set value 1b
execute if data storage gosh_chapter:work jump{mode:"retry"} run data modify storage gosh_chapter:work target.facts.retry_supply_pending set value 1b
execute if data storage gosh_chapter:work jump{mode:"debug"} unless data storage gosh_chapter:work jump{fresh:1b} run data modify storage gosh_chapter:work target.facts.jump_supply_pending set value 1b
data modify storage gosh_chapter:runtime previous_inv set from entity @s Inventory
tellraw @s {"text":"[配给] 补给没装下。腾出背包空位后自动补齐，期间暂停刷敌。","color":"yellow"}
