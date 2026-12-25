# 只取已提交的正式阶段。1B 楼梯底和所有普通点的空间判断均交给 Spawn。
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute if entity @s[gamemode=spectator] run return 0
execute if entity @s[nbt={Health:0f}] run return 0
execute if data storage gosh_chapter:state run{scene:"s1",chapter_stage:10} run function gosh_chapter:internal/scene/s1/garage
execute if data storage gosh_chapter:state run{scene:"s1",chapter_stage:15} run function gosh_chapter:internal/scene/s1/exit
execute if data storage gosh_chapter:state run{chapter_stage:30,safe:1b} run function gosh_chapter:internal/jump/leave
execute if data storage gosh_chapter:state run{chapter_stage:30,safe:1b} run return 0
execute if data storage gosh_chapter:state run{scene:"s2",settled:0b} run function gosh_chapter:internal/warehouse/tick
execute unless score #scan gosh.ch.tmp matches 0 run return 0
execute if data storage gosh_chapter:state run{scene:"s1",settled:0b} unless data storage gosh_chapter:state run.s1_cache_filled if loaded 33 2 -445 run function gosh_chapter:internal/scene/s1/refill_cache
data remove storage gosh_chapter:work zone
execute if data storage gosh_chapter:state run{scene:"s1",chapter_stage:10} run data modify storage gosh_chapter:work zone set value "1a"
execute if data storage gosh_chapter:state run{scene:"s1",chapter_stage:15} run data modify storage gosh_chapter:work zone set value "1b"
execute if data storage gosh_chapter:state run{chapter_stage:20} if data storage gosh_chapter:state run.spawn.zone run data modify storage gosh_chapter:work zone set value "off"
execute if data storage gosh_chapter:state run{scene:"s2",chapter_stage:30} run data modify storage gosh_chapter:work zone set value "2a"
execute if data storage gosh_chapter:state run{scene:"s2",chapter_stage:40} run data modify storage gosh_chapter:work zone set value "2b"
# 拿账本后只停止新调度，撤离或重试才清退残敌。
execute if data storage gosh_chapter:state run{chapter_stage:50} unless data storage gosh_chapter:state run.facts{ledger_verified:1b} if data storage gosh_chapter:state run.spawn.zone run data modify storage gosh_chapter:work zone set value "off"
execute if data storage gosh_chapter:state run{settled:1b} run data modify storage gosh_chapter:work zone set value "off"
execute unless data storage gosh_chapter:work zone run return 0
function gosh_chapter:internal/spawn/dispatch
