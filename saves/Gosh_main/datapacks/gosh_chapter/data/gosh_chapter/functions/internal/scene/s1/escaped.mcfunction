# 同轮停刷，抵达不发配给。重生点与已有 CP-20 重试落点共用。
function gosh_chapter:internal/restart/stop_field
execute unless data storage gosh_chapter:work accepted run return 0
execute store success score #land gosh.ch.tmp run spawnpoint @s -44 0 -416 0
execute unless score #land gosh.ch.tmp matches 1 run return 0
data modify storage gosh_chapter:state run merge value {chapter_stage:20,checkpoint:20,respawn:"s1",safe:0b}
data modify storage gosh_chapter:state run.facts.escaped set value 1b
data remove storage gosh_chapter:state run.facts.exit_armed
title @s actionbar {"text":"CP-20 · 逃生出口已保存","color":"green"}
tellraw @s [{"text":"[CP-20] ","color":"green"},{"text":"沿西侧往南走到公路。右键黑色肌肉车的车窗前往货仓。","color":"aqua"}]
