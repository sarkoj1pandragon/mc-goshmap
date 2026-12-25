execute if data storage gosh_chapter:state run.facts.warehouse{west:1b} run return 0
execute if data storage gosh_chapter:state run.facts.warehouse.rolling run return 0
function gosh_chapter:internal/event/verify
data modify storage gosh_protocol:call result set value {ok:0b,reason:"card_required"}
execute unless data storage gosh_chapter:work proof{ok:1b} run return 0
data modify storage gosh_chapter:state run.facts.warehouse.west set value 1b
playsound minecraft:block.iron_door.open block @s 372 0 -25 0.55 1.1
title @s actionbar {"text":"西门已解锁 · 穿过门洞进入主仓","color":"aqua"}
data modify storage gosh_protocol:call result set value {ok:1b}
