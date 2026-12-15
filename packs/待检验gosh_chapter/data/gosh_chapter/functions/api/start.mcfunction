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
data remove storage gosh_chapter:state pending
data modify storage gosh_chapter:state run.id set from storage gosh_chapter:state next_run
execute unless data storage gosh_chapter:state run.id run data modify storage gosh_chapter:state run.id set value 1
scoreboard players set #run_id gosh.ch.tmp 0
execute store result score #run_id gosh.ch.tmp run data get storage gosh_chapter:state run.id
scoreboard players set #next_run gosh.ch.tmp 0
scoreboard players operation #next_run gosh.ch.tmp = #run_id gosh.ch.tmp
scoreboard players add #next_run gosh.ch.tmp 1
execute store result storage gosh_chapter:state next_run int 1 run scoreboard players get #next_run gosh.ch.tmp
data modify storage gosh_chapter:state run set value {id:0,started:1b,chapter_stage:0,checkpoint:0,scene:"safehouse",settled:0b,elapsed:0,facts:{},visits:{s1:{visited:0b},s2:{visited:0b}}}
execute store result storage gosh_chapter:state run.id int 1 run scoreboard players get #run_id gosh.ch.tmp
data modify storage gosh_chapter:state owner set from entity @s UUID
playsound minecraft:ui.button.click master @s ~ ~ ~ 0.7 1.0
title @s times 10 50 15
title @s title {"text":"第一章 · 红沙账本","color":"gold","bold":true}
title @s subtitle {"text":"汽车旅馆 204 室","color":"gray"}
data modify storage gosh_protocol:call result set value {ok:1b,stage:0,arrival:"verified"}
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
