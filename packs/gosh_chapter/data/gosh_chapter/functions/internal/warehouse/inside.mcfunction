data modify storage gosh_chapter:work zone set value "2b"
function gosh_chapter:internal/spawn/dispatch
execute unless data storage gosh_chapter:work accepted run return 0
# 先确认换区成功，再截取同一名清洁工的精确位置和路段。重试不会重写这份快照。
data modify storage gosh_chapter:work bleach_capture set value 1b
function gosh_chapter:internal/warehouse/bleach
data remove storage gosh_chapter:work bleach_capture
data modify storage gosh_chapter:state run merge value {chapter_stage:40,checkpoint:40,respawn:"s2",safe:0b}
spawnpoint @s 382 0 -24 -90
data modify storage gosh_chapter:state run.facts.warehouse.entry set from storage gosh_chapter:work entry
data remove storage gosh_chapter:state run.facts.warehouse.reset
data remove storage gosh_chapter:state run.facts.warehouse.rolling
data remove storage gosh_chapter:state run.facts.warehouse.front_alarm
data remove storage gosh_chapter:state run.facts.warehouse.front_threshold
data remove storage gosh_chapter:state run.facts.warehouse.west_threshold
function gosh_chapter:internal/warehouse/grid
title @s actionbar {"text":"CP-40 · 已进入主仓","color":"green"}
execute if data storage gosh_chapter:state run.facts{power_cut:1b} run tellraw @s {"text":"主仓已断电，守卫仍会还击。前往北侧防爆门。","color":"aqua"}
execute unless data storage gosh_chapter:state run.facts{power_cut:1b} run tellraw @s {"text":"前往北侧防爆门。可以先上二楼解决监控员。","color":"aqua"}
