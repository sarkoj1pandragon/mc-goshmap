# 先撤销隐藏进度，连续击杀和被忽略的回调均不占用下一次触发。
advancement revoke @s only gosh_chapter:kill
execute unless data storage gosh_chapter:runtime info{state:"active"} run return 0
execute unless data storage gosh_chapter:state {enabled:1b,debug:0b,run:{started:1b,settled:0b}} run return 0
execute if data storage gosh_chapter:state pending run return 0
execute unless data storage gosh_chapter:state run{scene:"s1"} unless data storage gosh_chapter:state run{scene:"s2"} run return 0
execute store result score #kills gosh.ch.tmp run data get storage gosh_chapter:state run.kills
execute store result storage gosh_chapter:state run.kills int 1 run scoreboard players add #kills gosh.ch.tmp 1
