# 按访问号初始化一次。仅签发失败才等待背包变化，不因玩家随后丢弃物品而反复发放。
execute unless data storage gosh_interact:work task.visit run return 0
execute unless data storage gosh_interact:work task{card_verified:1b} unless data storage gosh_interact:work task{ledger_verified:1b} run return 0
execute store success score #new gosh.it.tmp run data modify storage gosh_interact:state restored set from storage gosh_interact:work task.visit
execute if score #new gosh.it.tmp matches 0 if data storage gosh_interact:state pending_inv store success score #new gosh.it.tmp run data modify storage gosh_interact:state pending_inv set from entity @s Inventory
execute unless score #new gosh.it.tmp matches 1 run return 0
data remove storage gosh_interact:state pending_inv
execute if data storage gosh_interact:work task{stage:50,ledger_verified:1b} run function gosh_interact:internal/warehouse/item/give_ledger
execute if data storage gosh_interact:work task{stage:50} unless score #valid gosh.it.tmp matches 1 run data modify storage gosh_interact:state pending_inv set from entity @s Inventory
execute if data storage gosh_interact:work task{stage:50} run return 0
execute unless data storage gosh_interact:work task{card_eligible:1b,card_verified:1b} run return 0
function gosh_interact:internal/card/grant
execute unless score #card gosh.it.tmp matches 1 run data modify storage gosh_interact:state pending_inv set from entity @s Inventory
execute unless score #card gosh.it.tmp matches 1 run return 0
execute unless data storage gosh_interact:work task{stage:30} unless data storage gosh_interact:work task{stage:40} run return 0
execute if data storage gosh_interact:work task.warehouse.fuse run return 0
execute if data storage gosh_interact:work task.warehouse{breached:1b} run return 0
function gosh_interact:internal/warehouse/item/give_charge
execute unless score #valid gosh.it.tmp matches 1 run data modify storage gosh_interact:state pending_inv set from entity @s Inventory
