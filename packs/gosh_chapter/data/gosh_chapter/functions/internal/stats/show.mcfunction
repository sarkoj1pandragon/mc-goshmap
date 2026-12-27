execute unless data storage gosh_chapter:state run{started:1b} run return 0
function gosh_chapter:internal/stats/summary
execute unless data storage gosh_chapter:state run{settled:1b} run tellraw @s {"text":"第一章 · 本局统计","color":"gold","bold":true}
execute if data storage gosh_chapter:state run{settled:1b} run tellraw @s {"text":"第一章已结案 · 红沙账本","color":"gold","bold":true}
data modify storage gosh_chapter:work tier_name set value "未确认"
execute if data storage gosh_chapter:work stats{tier:1} run data modify storage gosh_chapter:work tier_name set value "简单"
execute if data storage gosh_chapter:work stats{tier:2} run data modify storage gosh_chapter:work tier_name set value "普通"
execute if data storage gosh_chapter:work stats{tier:3} run data modify storage gosh_chapter:work tier_name set value "困难"
scoreboard players set #sixty gosh.ch.tmp 60
execute store result score #seconds gosh.ch.tmp run data get storage gosh_chapter:work stats.elapsed 0.05
scoreboard players operation #minutes gosh.ch.tmp = #seconds gosh.ch.tmp
scoreboard players operation #minutes gosh.ch.tmp /= #sixty gosh.ch.tmp
scoreboard players operation #seconds gosh.ch.tmp %= #sixty gosh.ch.tmp
tellraw @s [{"text":"难度 ","color":"gray"},{"storage":"gosh_chapter:work","nbt":"tier_name","color":"yellow"},"    用时 ",{"score":{"name":"#minutes","objective":"gosh.ch.tmp"},"color":"white"}," 分 ",{"score":{"name":"#seconds","objective":"gosh.ch.tmp"},"color":"white"}," 秒"]
tellraw @s [{"text":"击杀 ","color":"gray"},{"storage":"gosh_chapter:work","nbt":"stats.kills","color":"aqua"}," 人    阵亡 ",{"storage":"gosh_chapter:work","nbt":"stats.deaths","color":"white"}," 次"]
execute unless data storage gosh_chapter:work stats{gun_stats:1b} run tellraw @s {"text":"未接入枪械统计，请检查 GOSH Checkpoint 模组版本。","color":"yellow"}
execute unless data storage gosh_chapter:work stats{gun_stats:1b} run return 0
execute if data storage gosh_chapter:work stats{shots:0} run tellraw @s {"text":"命中率 —（未开枪）    耗弹 0 发","color":"gray"}
execute if data storage gosh_chapter:work stats{shots:0} run return 0
scoreboard players set #ten gosh.ch.tmp 10
execute store result score #percent gosh.ch.tmp run data get storage gosh_chapter:work stats.accuracy_permille
scoreboard players operation #decimal gosh.ch.tmp = #percent gosh.ch.tmp
scoreboard players operation #percent gosh.ch.tmp /= #ten gosh.ch.tmp
scoreboard players operation #decimal gosh.ch.tmp %= #ten gosh.ch.tmp
tellraw @s [{"text":"命中率 ","color":"gray"},{"score":{"name":"#percent","objective":"gosh.ch.tmp"},"color":"aqua"},{"text":".","color":"aqua"},{"score":{"name":"#decimal","objective":"gosh.ch.tmp"},"color":"aqua"},{"text":"%","color":"aqua"},"（",{"storage":"gosh_chapter:work","nbt":"stats.hits"},"/",{"storage":"gosh_chapter:work","nbt":"stats.shots"},"）    耗弹 ",{"storage":"gosh_chapter:work","nbt":"stats.ammo_used","color":"white"}," 发"]
