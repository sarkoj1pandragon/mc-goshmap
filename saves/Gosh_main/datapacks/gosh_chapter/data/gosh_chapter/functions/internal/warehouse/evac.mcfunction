execute unless data storage gosh_chapter:state run.facts{ledger_verified:1b} run return 0
execute if data storage gosh_chapter:state run{settled:1b} run return 0
data modify storage gosh_chapter:work command set value "evac"
function gosh_chapter:internal/warehouse/apply
execute unless data storage gosh_chapter:work applied{ok:1b} run return 0
data remove storage gosh_chapter:work accepted
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run function gosh_chapter:internal/restart/stop_field
execute if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run return 0
data modify storage gosh_chapter:state run.settled set value 1b
data modify storage gosh_chapter:state last_completion set value {chapter:1}
data modify storage gosh_chapter:state last_completion.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_chapter:state last_completion.elapsed set from storage gosh_chapter:state run.elapsed
playsound minecraft:block.piston.extend block @s ~ ~ ~ 0.5 0.6
effect give @s minecraft:blindness 3 0 true
title @s times 10 80 20
title @s subtitle {"text":"账本已送达 · 成功撤离","color":"aqua"}
title @s title {"text":"第一章 完 · 红沙账本","color":"gold","bold":true}
execute store result score #seconds gosh.ch.tmp run data get storage gosh_chapter:state run.elapsed 0.05
tellraw @s [{"text":"第一章已结案 · 行动用时 ","color":"gold"},{"score":{"name":"#seconds","objective":"gosh.ch.tmp"}},{"text":" 秒"}]
data modify storage gosh_protocol:call result set value {ok:1b}
