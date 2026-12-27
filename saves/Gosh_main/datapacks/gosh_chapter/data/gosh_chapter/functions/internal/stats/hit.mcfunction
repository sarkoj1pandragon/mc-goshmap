# 换局、重试或切关后，旧子弹不能给新现场记命中。与击杀共用同一套目标判定。
execute unless data storage gosh_chapter:work gun.run_id run return 0
execute unless data storage gosh_chapter:work gun.visit run return 0
execute store success score #wrong_shot gosh.ch.tmp run data modify storage gosh_chapter:work gun.run_id set from storage gosh_protocol:call result.run_id
execute if score #wrong_shot gosh.ch.tmp matches 1 run return 0
execute store success score #wrong_shot gosh.ch.tmp run data modify storage gosh_chapter:work gun.visit set from storage gosh_protocol:call result.visit
execute if score #wrong_shot gosh.ch.tmp matches 1 run return 0
execute unless predicate gosh_chapter:active_enemy run return 0
execute store result score #shots gosh.ch.tmp run data get storage gosh_chapter:state run.shots
execute store result score #hits gosh.ch.tmp run data get storage gosh_chapter:state run.hits
execute if score #hits gosh.ch.tmp >= #shots gosh.ch.tmp run return 0
execute store result storage gosh_chapter:state run.hits int 1 run scoreboard players add #hits gosh.ch.tmp 1
data modify storage gosh_protocol:call result.ok set value 1b
