# 以出车访问号为准。CP-30 整备区也运行，换片区不会换访问号。
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_enemy",state:"active"}] run return 0
execute unless data storage gosh_chapter:state run.visits.s2.op run return 0
data modify storage gosh_protocol:call packet set value {from:"gosh_chapter",action:"sync",key:{}}
data modify storage gosh_protocol:call packet.key.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_protocol:call packet.key.visit set from storage gosh_chapter:state run.visits.s2.op
data modify storage gosh_protocol:call packet.stage set from storage gosh_chapter:state run.chapter_stage
execute if data storage gosh_chapter:state run.facts{warehouse_test:1b} run data modify storage gosh_protocol:call packet.hidden set value 1b
execute if data storage gosh_chapter:state run.facts.bleach_start run data modify storage gosh_protocol:call packet.start set from storage gosh_chapter:state run.facts.bleach_start
execute if data storage gosh_chapter:state run.facts.warehouse{breached:1b} run data modify storage gosh_protocol:call packet.breached set value 1b
execute if data storage gosh_chapter:work bleach_capture run data modify storage gosh_protocol:call packet.capture set value 1b
data remove storage gosh_protocol:call result
function #gosh_chapter:call/enemy/bleach
data modify storage gosh_chapter:state bleach_active set value 1b
execute unless data storage gosh_protocol:call result.doors run data remove storage gosh_chapter:state run.facts.bleach_doors
execute if data storage gosh_protocol:call result.doors run data modify storage gosh_chapter:state run.facts.bleach_doors set from storage gosh_protocol:call result.doors
execute if data storage gosh_chapter:work bleach_capture if data storage gosh_protocol:call result.snapshot run data modify storage gosh_chapter:state run.facts.bleach_start set from storage gosh_protocol:call result.snapshot
data remove storage gosh_protocol:call packet
data remove storage gosh_protocol:call result
