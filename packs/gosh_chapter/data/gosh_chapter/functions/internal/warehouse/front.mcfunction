execute if data storage gosh_chapter:state run.facts.warehouse{front:1b} run return 0
execute if data storage gosh_chapter:state run.facts.warehouse.rolling run return 0
function gosh_chapter:internal/event/verify
data modify storage gosh_protocol:call result set value {ok:0b,reason:"card_required"}
execute unless data storage gosh_chapter:work proof{ok:1b} run return 0
data modify storage gosh_chapter:state run.facts.warehouse.rolling set value 60
data modify storage gosh_chapter:state run.facts.warehouse.front_alarm set value 1b
function gosh_chapter:internal/warehouse/force
playsound minecraft:block.piston.extend block @s 395 1 -20 0.6 0.7
tellraw @s {"text":"正门卷帘开启中，外围已收到警报。","color":"gold"}
data modify storage gosh_protocol:call result set value {ok:1b}
