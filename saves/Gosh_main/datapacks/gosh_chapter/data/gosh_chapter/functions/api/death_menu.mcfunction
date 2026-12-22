# 只向进行中的单人任务提供死亡菜单。玩家此刻可能已是零血量。
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"unavailable"}
execute unless entity @s[type=minecraft:player,gamemode=!spectator] run return 0
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute unless data storage gosh_chapter:state run{started:1b,settled:0b} run return 0
execute if data storage gosh_chapter:state run{chapter_stage:0} run return 0
execute store result score #cp gosh.ch.tmp run data get storage gosh_chapter:state run.checkpoint
execute unless score #cp gosh.ch.tmp matches 10 unless score #cp gosh.ch.tmp matches 15 unless score #cp gosh.ch.tmp matches 20 unless score #cp gosh.ch.tmp matches 30 unless score #cp gosh.ch.tmp matches 40 unless score #cp gosh.ch.tmp matches 50 run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_protocol:call result.checkpoint set from storage gosh_chapter:state run.checkpoint
