# 生成与重载校验都针对本次 limits 副本计算，不能改写基础配置。
# 1A 共 24 个常驻点，另留 3 个增援位置。只扩展默认配置，保留玩家自定义上限。
execute if data storage gosh_enemy:work s{code:3,context:{scene:"s1",zone:"1a"}} if data storage gosh_enemy:work limits{cap_normal:12,cap_alarm:15} run data modify storage gosh_enemy:work limits merge value {cap_normal:24,cap_alarm:27}
execute store result score #nc gosh.en.tmp run data get storage gosh_enemy:work limits.cap_normal
execute store result score #ac gosh.en.tmp run data get storage gosh_enemy:work limits.cap_alarm
scoreboard players operation #free gosh.en.tmp = #ac gosh.en.tmp
scoreboard players operation #free gosh.en.tmp -= #total gosh.en.tmp
scoreboard players operation #free gosh.en.tmp -= #reserve gosh.en.tmp
scoreboard players operation #slots gosh.en.tmp = #nc gosh.en.tmp
scoreboard players operation #slots gosh.en.tmp -= #normal gosh.en.tmp
scoreboard players operation #slots gosh.en.tmp -= #reserve gosh.en.tmp
scoreboard players set #conflict gosh.en.tmp 0
execute if score #nc gosh.en.tmp > #ac gosh.en.tmp run scoreboard players set #conflict gosh.en.tmp 1
execute if score #must gosh.en.tmp > #nc gosh.en.tmp run scoreboard players set #conflict gosh.en.tmp 1
execute if score #slots gosh.en.tmp matches ..-1 run scoreboard players set #conflict gosh.en.tmp 1
execute if score #free gosh.en.tmp matches ..-1 run scoreboard players set #conflict gosh.en.tmp 1
