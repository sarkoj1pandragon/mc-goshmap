# 开新局时收回旧局彩蛋。死亡重试和同局跳关不经过这里。
clear @s #gosh_chapter:s1_cache_equipment{gosh_s1_cache:1b}
data remove storage gosh_chapter:state pending
data modify storage gosh_chapter:state run.id set from storage gosh_chapter:state next_run
execute unless data storage gosh_chapter:state run.id run data modify storage gosh_chapter:state run.id set value 1
scoreboard players set #run_id gosh.ch.tmp 0
execute store result score #run_id gosh.ch.tmp run data get storage gosh_chapter:state run.id
scoreboard players set #next_run gosh.ch.tmp 0
scoreboard players operation #next_run gosh.ch.tmp = #run_id gosh.ch.tmp
scoreboard players add #next_run gosh.ch.tmp 1
execute store result storage gosh_chapter:state next_run int 1 run scoreboard players get #next_run gosh.ch.tmp
scoreboard players reset @s gosh.ch.falls
data modify storage gosh_chapter:state run set value {id:0,started:1b,chapter_stage:0,checkpoint:0,scene:"safehouse",settled:0b,elapsed:0,kills:0,deaths:0,shots:0,hits:0,ammo_used:0,facts:{},visits:{s1:{visited:0b},s2:{visited:0b}}}
execute store result storage gosh_chapter:state run.id int 1 run scoreboard players get #run_id gosh.ch.tmp
execute unless predicate gosh_chapter:has_saturation run function gosh_chapter:internal/saturation/give
