# 到站时由 travel/finish 回满生命。这里只补物资，不补枪或装弹。
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run return 0
data modify storage gosh_chapter:work top_up set value "warehouse"
function gosh_chapter:internal/ration/request
execute if data storage gosh_chapter:work ration{ok:1b} run return 0
# 满包沿用既有等待流程，服务不可用时不把玩家困在整备区。
execute unless data storage gosh_chapter:work ration{reason:"no_space"} unless data storage gosh_chapter:work ration{reason:"inventory_conflict"} run tellraw @s {"text":"[货仓整备] 配给未发齐，请检查整备和医疗配给服务。","color":"yellow"}
execute unless data storage gosh_chapter:work ration{reason:"no_space"} unless data storage gosh_chapter:work ration{reason:"inventory_conflict"} run return 0
data modify storage gosh_chapter:state run.visits.s2.supply_pending set value 1b
data modify storage gosh_chapter:state run.ration_wait set value 1b
data modify storage gosh_chapter:runtime previous_inv set from entity @s Inventory
tellraw @s {"text":"[货仓整备] 请整理背包，腾出空位后自动补齐备弹和急救包。","color":"yellow"}
