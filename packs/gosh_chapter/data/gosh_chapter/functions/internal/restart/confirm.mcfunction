data modify storage gosh_protocol:call result set value {ok:0b,reason:"confirmation_expired"}
execute unless data storage gosh_chapter:runtime restart.time run return 0
execute store result score #requested gosh.ch.tmp run data get storage gosh_chapter:runtime restart.time
scoreboard players operation #restart_now gosh.ch.tmp -= #requested gosh.ch.tmp
execute store result score #requested gosh.ch.tmp run data get storage gosh_chapter:runtime restart.run_id
execute store result score #current_run gosh.ch.tmp run data get storage gosh_chapter:state run.id
execute store result score #asked_stage gosh.ch.tmp run data get storage gosh_chapter:runtime restart.stage
execute store result score #now_stage gosh.ch.tmp run data get storage gosh_chapter:state run.chapter_stage
data remove storage gosh_chapter:runtime restart
execute unless score #asked_stage gosh.ch.tmp = #now_stage gosh.ch.tmp run return 0
execute unless score #restart_now gosh.ch.tmp matches 0..599 run return 0
execute unless score #requested gosh.ch.tmp = #current_run gosh.ch.tmp run return 0

# 保持旧局号授权，沿用原有 off 指令，只有 Spawn 和 Enemy 均确认后才进入重开流程。
execute unless data storage gosh_chapter:state pending run function gosh_chapter:internal/restart/stop
execute if data storage gosh_chapter:state pending{kind:"restart"} run function gosh_chapter:internal/restart/finish
