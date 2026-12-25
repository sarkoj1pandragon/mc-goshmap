# 只在正常坐车抵达时调用一次。跳关与重试走独立的配给路径。
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run return 0
data modify storage gosh_chapter:work medkits_only set value 1b
function gosh_chapter:internal/ration/request
execute if data storage gosh_chapter:work ration{ok:1b} run return 0
# 满包沿用既有等待流程，服务不可用时不把玩家困在整备区。
execute unless data storage gosh_chapter:work ration{reason:"no_space"} unless data storage gosh_chapter:work ration{reason:"inventory_conflict"} run tellraw @s {"text":"[货仓整备] 急救包未发放，请检查医疗配给服务。","color":"yellow"}
execute unless data storage gosh_chapter:work ration{reason:"no_space"} unless data storage gosh_chapter:work ration{reason:"inventory_conflict"} run return 0
data modify storage gosh_chapter:state run.visits.s2.medkits_pending set value 1b
data modify storage gosh_chapter:state run.ration_wait set value 1b
data modify storage gosh_chapter:runtime previous_inv set from entity @s Inventory
tellraw @s {"text":"[货仓整备] 背包装不下急救包，腾出空位后自动补发。","color":"yellow"}
