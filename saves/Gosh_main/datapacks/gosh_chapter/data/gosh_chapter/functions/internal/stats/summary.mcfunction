# 面板、手册、状态接口和撤离使用同一份统计。结案后读冻结的结果。
execute if data storage gosh_chapter:state run{settled:1b} if data storage gosh_chapter:state last_completion.accuracy_permille run data modify storage gosh_chapter:work stats set from storage gosh_chapter:state last_completion
execute if data storage gosh_chapter:state run{settled:1b} if data storage gosh_chapter:state last_completion.accuracy_permille run return 0
data modify storage gosh_chapter:work stats set value {chapter:1,tier:0,gun_stats:0b,accuracy_permille:-1}
data modify storage gosh_chapter:work stats.run_id set from storage gosh_chapter:state run.id
data modify storage gosh_chapter:work stats.elapsed set from storage gosh_chapter:state run.elapsed
data modify storage gosh_chapter:work stats.kills set from storage gosh_chapter:state run.kills
data modify storage gosh_chapter:work stats.deaths set from storage gosh_chapter:state run.deaths
data modify storage gosh_chapter:work stats.tier set from storage gosh_chapter:state run.tier
execute if data storage gosh_chapter:state run{chapter_stage:0} run function gosh_chapter:internal/stats/tier
execute unless data storage gosh_chapter:state run{chapter_stage:0} unless data storage gosh_chapter:state run.tier run function gosh_chapter:internal/stats/tier
data modify storage gosh_chapter:work stats.gun_stats set from storage gosh_chapter:runtime gun_stats
data modify storage gosh_chapter:work stats.shots set from storage gosh_chapter:state run.shots
data modify storage gosh_chapter:work stats.hits set from storage gosh_chapter:state run.hits
data modify storage gosh_chapter:work stats.ammo_used set from storage gosh_chapter:state run.ammo_used
# 只在查看或结算时计算。千分数四舍五入，无射击时不做除法。
execute store result score #shots gosh.ch.tmp run data get storage gosh_chapter:work stats.shots
execute unless score #shots gosh.ch.tmp matches 1.. run return 0
execute store result score #ratio gosh.ch.tmp run data get storage gosh_chapter:work stats.hits 1000
execute store result score #half gosh.ch.tmp run data get storage gosh_chapter:work stats.shots 0.5
scoreboard players operation #ratio gosh.ch.tmp += #half gosh.ch.tmp
scoreboard players operation #ratio gosh.ch.tmp /= #shots gosh.ch.tmp
execute store result storage gosh_chapter:work stats.accuracy_permille int 1 run scoreboard players get #ratio gosh.ch.tmp
