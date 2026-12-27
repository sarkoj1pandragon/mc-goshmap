# 进度条件只能读分数。提交片区或访问号时从本局刷新，-1 排除未启用的现场。
scoreboard players set #kill_zone gosh.ch.tmp -1
scoreboard players set #kill_visit gosh.ch.tmp -1
# 清洁工使用局号和货仓访问号，换区或拿到账本后仍可能留在现场。
execute if data storage gosh_chapter:state run{scene:"s2"} store result score #kill_run gosh.ch.tmp run data get storage gosh_chapter:state run.id
execute if data storage gosh_chapter:state run{scene:"s2"} store result score #kill_visit gosh.ch.tmp run data get storage gosh_chapter:state run.visits.s2.op
execute unless data storage gosh_chapter:state run.spawn.zone_epoch run return 0
execute if data storage gosh_chapter:state run.spawn{zone:"off"} run return 0
execute store result score #kill_zone gosh.ch.tmp run data get storage gosh_chapter:state run.spawn.zone_epoch
execute store result score #kill_round gosh.ch.tmp run data get storage gosh_chapter:state run.spawn.round
execute store result score #kill_epoch gosh.ch.tmp run data get storage gosh_chapter:state run.spawn.clear_epoch
