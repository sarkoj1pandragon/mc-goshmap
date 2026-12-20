data modify storage gosh_chapter:work packet set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b,reason:"invalid_source"}
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_chapter:work packet{from:"gosh_hub",chapter:1} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inactive"}
execute unless data storage gosh_chapter:runtime {info:{state:"active"}} run return 0
execute unless data storage gosh_chapter:state {enabled:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"already_started"}
execute if data storage gosh_chapter:state run{started:1b} run return 0
data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_service",missing:["safehouse"]}
execute unless data storage gosh_protocol:catalog current.status[{id:"gosh_safehouse",state:"active"}] run return 0
function #gosh_chapter:call/safehouse/tp
execute at @s run function gosh_chapter:internal/scene/s0/arrive
data modify storage gosh_protocol:call result set value {ok:0b,reason:"arrival_unverified"}
execute unless score #s0_arrive_ok gosh.ch.tmp matches 1 run return 0
function gosh_chapter:internal/scene/s0/new_run
