# Forge 用玩家上报开火，用受击实体上报有效命中。弹丸分组和每发去重在服务端完成。
data remove storage gosh_chapter:work gun
data modify storage gosh_chapter:work gun set from storage gosh_protocol:call packet
data remove storage gosh_protocol:call packet
data modify storage gosh_protocol:call result set value {ok:0b}
execute if data storage gosh_chapter:work gun{event:"ready"} if entity @s[type=minecraft:player] run data modify storage gosh_chapter:runtime gun_stats set value 1b
execute if data storage gosh_chapter:work gun{event:"ready"} if entity @s[type=minecraft:player] run data modify storage gosh_protocol:call result.ok set value 1b
execute if data storage gosh_chapter:work gun{event:"ready"} run return 0
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b}} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute if data storage gosh_chapter:state run{scene:"s1"} run data modify storage gosh_protocol:call result.visit set from storage gosh_chapter:state run.visits.s1.op
execute if data storage gosh_chapter:state run{scene:"s2"} run data modify storage gosh_protocol:call result.visit set from storage gosh_chapter:state run.visits.s2.op
execute unless data storage gosh_protocol:call result.visit run return 0
data modify storage gosh_protocol:call result.run_id set from storage gosh_chapter:state run.id
execute if data storage gosh_chapter:work gun{event:"shot"} if entity @s[type=minecraft:player,gamemode=!spectator] run function gosh_chapter:internal/stats/shot
execute if data storage gosh_chapter:work gun{event:"hit"} run function gosh_chapter:internal/stats/hit
