# 玩家已完成原版重生。仅接受死亡当时的局号和检查点。
data remove storage gosh_chapter:work death
data modify storage gosh_chapter:work death set from storage gosh_protocol:call packet
function gosh_chapter:api/death_menu
execute unless data storage gosh_protocol:call result{ok:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"stale_death"}
execute unless data storage gosh_chapter:work death.run_id run return 0
execute unless data storage gosh_chapter:work death.checkpoint run return 0
execute store success score #changed gosh.ch.tmp run data modify storage gosh_chapter:work death.run_id set from storage gosh_chapter:state run.id
execute if score #changed gosh.ch.tmp matches 1 run return 0
execute store success score #changed gosh.ch.tmp run data modify storage gosh_chapter:work death.checkpoint set from storage gosh_chapter:state run.checkpoint
execute if score #changed gosh.ch.tmp matches 1 run return 0
data modify storage gosh_protocol:call result.reason set value "invalid_action"
execute if data storage gosh_chapter:work death{action:"retry"} run data modify storage gosh_protocol:call packet set value {mode:"retry"}
execute if data storage gosh_chapter:work death{action:"restart"} run data modify storage gosh_protocol:call packet set value {mode:"debug",stage:10,fresh:1b}
execute if data storage gosh_chapter:work death{action:"safehouse"} run data modify storage gosh_protocol:call packet set value {mode:"debug",stage:0,fresh:1b}
execute unless data storage gosh_protocol:call packet.mode run return 0
function gosh_chapter:api/jump
