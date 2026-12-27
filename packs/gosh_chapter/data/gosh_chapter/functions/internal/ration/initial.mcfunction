# 204 初始化没有作战片区。无空位时可整理后通过补给桌领取。
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_checkpoint",state:"active"}] run return 0
data modify storage gosh_chapter:work initial_supply set value 1b
function gosh_chapter:internal/ration/request
data remove storage gosh_chapter:work initial_supply
execute unless data storage gosh_chapter:work ration{ok:1b} run tellraw @s {"text":"[配给] 补给没拿齐。腾出空位后，右键 204 室的补给桌。","color":"yellow"}
