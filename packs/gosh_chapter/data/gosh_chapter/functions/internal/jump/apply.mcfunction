data remove storage gosh_chapter:work visit
execute unless data storage gosh_chapter:work jump{stage:0} run function gosh_chapter:internal/jump/prepare
execute unless data storage gosh_chapter:work jump{stage:0} unless data storage gosh_chapter:work visit.op run return 0
execute if data storage gosh_chapter:work jump{mode:"debug"} if data storage gosh_chapter:work visit.op run function gosh_chapter:internal/jump/items
data modify storage gosh_protocol:call packet set value {}
execute if data storage gosh_chapter:work jump{stage:0} run function gosh_chapter:internal/call/loadout/unlock_difficulty
execute unless data storage gosh_chapter:work jump{stage:0} run function gosh_chapter:internal/call/loadout/lock_difficulty
data modify storage gosh_protocol:call result set value {ok:0b,reason:"loadout_failed"}
execute unless data storage gosh_chapter:work res{ok:1b} run return 0
data modify storage gosh_chapter:work target.tier set from storage gosh_chapter:work res.tier
# 只有非战斗目标才需单独停刷。战斗到战斗由 Spawn.select 原子切换。
execute if data storage gosh_chapter:work {destination:"off"} if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} run function gosh_chapter:internal/restart/stop_field
execute if data storage gosh_chapter:work {destination:"off"} if data storage gosh_chapter:state run.spawn.zone unless data storage gosh_chapter:state run.spawn{zone:"off"} unless data storage gosh_chapter:work accepted run return 0
# 跨阶段跳转先在离开前清理当前加载区的碎玻璃和掉落物。
scoreboard players set #stage_changed gosh.ch.tmp 0
data remove storage gosh_chapter:work tmp_stage
data modify storage gosh_chapter:work tmp_stage set from storage gosh_chapter:state run.chapter_stage
execute if data storage gosh_chapter:state run{started:1b} store success score #stage_changed gosh.ch.tmp run data modify storage gosh_chapter:work tmp_stage set from storage gosh_chapter:work target.chapter_stage
data remove storage gosh_chapter:work tmp_stage
execute if score #stage_changed gosh.ch.tmp matches 1 run function gosh_chapter:internal/restart/restore_glass
execute if score #stage_changed gosh.ch.tmp matches 1 run kill @e[type=minecraft:item]
scoreboard players set #land gosh.ch.tmp 0
execute if data storage gosh_chapter:work jump{stage:0} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s 0.5 0 -0.5 180 0
execute if data storage gosh_chapter:work jump{stage:10} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s -19.5 0 -373.5 180 0
execute if data storage gosh_chapter:work jump{stage:15} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s -2.5 0 -504.5 180 0
execute if data storage gosh_chapter:work jump{stage:20} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s -43.5 0 -415.5 0 0
execute if data storage gosh_chapter:work jump{stage:30} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s 382.5 0 36.5 180 0
execute if data storage gosh_chapter:work jump{stage:40} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s 382.5 0 -23.5 -90 0
execute if data storage gosh_chapter:work jump{stage:50} in minecraft:overworld store success score #land gosh.ch.tmp run tp @s 400.5 0 -109.5 180 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"teleport_failed"}
execute unless score #land gosh.ch.tmp matches 1 run return 0
# 落地后恢复目标加载区的碎玻璃并清理掉落物，再开启新轮次。
function gosh_chapter:internal/restart/restore_glass
kill @e[type=minecraft:item]
execute unless data storage gosh_chapter:state run{started:1b} run function gosh_chapter:internal/jump/start
execute at @s run function gosh_chapter:internal/ration/restore
execute if data storage gosh_protocol:call result{reason:"stop_failed"} run return 0
execute unless data storage gosh_chapter:work target{ration_wait:1b} unless data storage gosh_chapter:work {destination:"off"} at @s run function gosh_chapter:internal/jump/activate
execute unless data storage gosh_chapter:work target{ration_wait:1b} unless data storage gosh_chapter:work {destination:"off"} unless data storage gosh_chapter:work accepted run return 0
# 新局在目标片区确认后才提交。正常重试保留计时和局号。
execute if data storage gosh_chapter:work jump{fresh:1b} run function gosh_chapter:internal/jump/start
data remove storage gosh_chapter:runtime restart
data remove storage gosh_chapter:state run.spawn
data remove storage gosh_chapter:state run.facts
data remove storage gosh_chapter:state run.respawn
data remove storage gosh_chapter:state run.ration_wait
data modify storage gosh_chapter:state run merge from storage gosh_chapter:work target
execute if data storage gosh_chapter:work jump{mode:"debug",stage:30} run effect give @s minecraft:instant_health 1 10 true
execute if data storage gosh_chapter:work jump{mode:"debug"} unless data storage gosh_chapter:work jump{fresh:1b} run function gosh_chapter:internal/jump/reset_box
execute if data storage gosh_chapter:work jump{mode:"retry",stage:15} run data modify storage gosh_chapter:state run.closed_15 set value 1b
execute if data storage gosh_chapter:work jump{mode:"retry",stage:40} run data modify storage gosh_chapter:state run.closed_40 set value 1b
execute if data storage gosh_chapter:work target{scene:"s1"} run data modify storage gosh_chapter:state run.visits.s1 set from storage gosh_chapter:work visit
execute if data storage gosh_chapter:work target{scene:"s2"} run data modify storage gosh_chapter:state run.visits.s2 set from storage gosh_chapter:work visit
execute unless data storage gosh_chapter:work target{ration_wait:1b} unless data storage gosh_chapter:work {destination:"off"} run data modify storage gosh_chapter:state run.spawn set from storage gosh_chapter:work res.context
function gosh_chapter:internal/kills/context
execute if data storage gosh_chapter:work jump{stage:0,fresh:1b} at @s run function gosh_chapter:internal/ration/initial
execute if data storage gosh_chapter:work jump{stage:0,mode:"retry"} at @s run function gosh_chapter:internal/ration/initial
execute at @s run spawnpoint @s ~ ~ ~
data modify storage gosh_chapter:state run.respawn set from storage gosh_chapter:state run.scene
data modify storage gosh_protocol:call result set value {ok:1b,live:1b}
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state run.chapter_stage
data modify storage gosh_protocol:call result.zone set from storage gosh_chapter:work destination
execute if data storage gosh_chapter:state run{ration_wait:1b} run data modify storage gosh_protocol:call result merge value {ration_wait:1b,zone:"off"}
scoreboard players set #cleanup_wait gosh.ch.tmp 2
execute if data storage gosh_chapter:state run{safe:1b} unless data storage gosh_chapter:state run.ration_wait run function gosh_chapter:internal/jump/notice
