# 全局倍率转成整数百分比，供 20 个角色共用。成功时清除正在检查的字段。
data modify storage gosh_enemy:config issue.field set value "damage_multiplier"
execute store success score #numeric gosh.en.tmp store result score #damageMul gosh.en.tmp run data get storage gosh_enemy:config draft.global.damage_multiplier 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #damageMul gosh.en.tmp matches 0..10000 run return 0
scoreboard players add #damageMul gosh.en.tmp 5
scoreboard players operation #damageMul gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.damage_multiplier double 0.01 run scoreboard players get #damageMul gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "reload_multiplier"
execute store success score #numeric gosh.en.tmp store result score #reloadMul gosh.en.tmp run data get storage gosh_enemy:config draft.global.reload_multiplier 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #reloadMul gosh.en.tmp matches 100..10000 run return 0
scoreboard players add #reloadMul gosh.en.tmp 5
scoreboard players operation #reloadMul gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.reload_multiplier double 0.01 run scoreboard players get #reloadMul gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "interval_multiplier"
execute store success score #numeric gosh.en.tmp store result score #paceMul gosh.en.tmp run data get storage gosh_enemy:config draft.global.interval_multiplier 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #paceMul gosh.en.tmp matches 100..10000 run return 0
scoreboard players add #paceMul gosh.en.tmp 5
scoreboard players operation #paceMul gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.interval_multiplier double 0.01 run scoreboard players get #paceMul gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "accuracy_bonus"
execute store success score #numeric gosh.en.tmp store result score #aimBonus gosh.en.tmp run data get storage gosh_enemy:config draft.global.accuracy_bonus 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #aimBonus gosh.en.tmp matches -100..100 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #aimBonus gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.accuracy_bonus
execute if score #different gosh.en.tmp matches 1 run return 0
data remove storage gosh_enemy:config issue.field
