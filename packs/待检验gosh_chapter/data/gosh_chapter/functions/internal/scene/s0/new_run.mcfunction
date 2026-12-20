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
function gosh_chapter:internal/scene/s0/respawn
function gosh_chapter:internal/book/issue
playsound minecraft:ui.button.click master @s ~ ~ ~ 0.7 1.0
title @s times 10 50 15
title @s title {"text":"第一章 · 红沙账本","color":"gold","bold":true}
title @s subtitle {"text":"汽车旅馆 204 室","color":"gray"}
data modify storage gosh_protocol:call result set value {ok:1b,stage:0,arrival:"verified"}
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
