data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_chapter:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"not_started"}
execute unless data storage gosh_chapter:state run{started:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"busy"}
execute if data storage gosh_chapter:state pending run return 0
execute if data storage gosh_chapter:state run{ration_wait:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:1b,stage:0}
data modify storage gosh_protocol:call result.stage set from storage gosh_chapter:state run.chapter_stage
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_protocol:call result.checkpoint set from storage gosh_chapter:state run.checkpoint
execute if data storage gosh_chapter:state run{chapter_stage:15,closed_15:1b} run data modify storage gosh_protocol:call result.box_closed set value 1b
execute if data storage gosh_chapter:state run{chapter_stage:40,closed_40:1b} run data modify storage gosh_protocol:call result.box_closed set value 1b
execute if data storage gosh_chapter:state run{settled:1b} run data modify storage gosh_protocol:call result.box_closed set value 1b

execute if data storage gosh_chapter:state run{chapter_stage:30,safe:1b} in minecraft:overworld positioned 382.5 0 36.5 if entity @s[distance=..8] run data modify storage gosh_protocol:call result.can_equip set value 1b
