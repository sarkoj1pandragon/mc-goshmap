# 非活动关只保留最近一轮的消耗与派兵凭据，不保存实体、片区警戒或活动中心。
data modify storage gosh_enemy:work inactive set value []
data modify storage gosh_enemy:work pending_scenes set value []
data modify storage gosh_enemy:work pending_scenes set from storage gosh_enemy:state inactive_scenes
execute if data storage gosh_enemy:work pending_scenes[0] run function gosh_enemy:internal/field/find_scene
execute unless data storage gosh_enemy:state field.context.scene run return 0
data modify storage gosh_enemy:work record set value {}
data modify storage gosh_enemy:work record.context set from storage gosh_enemy:state field.context
data modify storage gosh_enemy:work record.active_round set from storage gosh_enemy:state field.active_round
data modify storage gosh_enemy:work record.stopped set from storage gosh_enemy:state field.stopped
data modify storage gosh_enemy:work record.consumed set from storage gosh_enemy:state field.consumed
data modify storage gosh_enemy:work record.reinforced_round set from storage gosh_enemy:state field.reinforced_round
data modify storage gosh_enemy:work record.power_cut_round set from storage gosh_enemy:state field.power_cut_round
data modify storage gosh_enemy:work inactive append from storage gosh_enemy:work record
