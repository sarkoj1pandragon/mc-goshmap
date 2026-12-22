# 保留整数万分比供补丁使用，避免从浮点倍率二次截断。面板显示对应的小数。
data modify storage gosh_enemy:config row.combat set value {}
data modify storage gosh_enemy:config issue.field set value "damage_multiplier"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.damage_multiplier 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
scoreboard players operation #v gosh.en.tmp *= #damageMul gosh.en.tmp
execute unless score #v gosh.en.tmp matches 0..100000 run return 0
execute store result storage gosh_enemy:config row.combat.damage int 1 run scoreboard players get #v gosh.en.tmp
execute store result storage gosh_enemy:config row.damage_multiplier double 0.0001 run scoreboard players get #v gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "reload_speed"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.reload_speed 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 100..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
scoreboard players operation #v gosh.en.tmp *= #reloadMul gosh.en.tmp
execute unless score #v gosh.en.tmp matches 1000..100000 run return 0
execute store result storage gosh_enemy:config row.combat.reload int 1 run scoreboard players get #v gosh.en.tmp
execute store result storage gosh_enemy:config row.reload_speed double 0.0001 run scoreboard players get #v gosh.en.tmp

# 非零时间向最近的整 tick 取整，至少 1 tick。保留 0 作为模组默认值。
data modify storage gosh_enemy:config issue.field set value "shot_interval"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.shot_interval 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..200 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.shot_interval
execute if score #different gosh.en.tmp matches 1 run return 0
scoreboard players operation #v gosh.en.tmp *= #paceMul gosh.en.tmp
execute if score #v gosh.en.tmp matches 1..49 run scoreboard players set #v gosh.en.tmp 50
scoreboard players add #v gosh.en.tmp 50
scoreboard players operation #v gosh.en.tmp /= #hundred gosh.en.tmp
execute store result storage gosh_enemy:config row.shot_interval int 1 run scoreboard players get #v gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "burst_delay"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.burst_delay 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..400 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.burst_delay
execute if score #different gosh.en.tmp matches 1 run return 0
scoreboard players operation #v gosh.en.tmp *= #paceMul gosh.en.tmp
execute if score #v gosh.en.tmp matches 1..49 run scoreboard players set #v gosh.en.tmp 50
scoreboard players add #v gosh.en.tmp 50
scoreboard players operation #v gosh.en.tmp /= #hundred gosh.en.tmp
execute store result storage gosh_enemy:config row.burst_delay int 1 run scoreboard players get #v gosh.en.tmp
execute store result storage gosh_enemy:config row.combat.pace int 1 run scoreboard players get #paceMul gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "post_reload_delay"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.post_reload_delay 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches -1..400 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.post_reload_delay
execute if score #different gosh.en.tmp matches 1 run return 0

data modify storage gosh_enemy:config issue.field set value "burst_count"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.burst_count 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..100 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.burst_count
execute if score #different gosh.en.tmp matches 1 run return 0

data modify storage gosh_enemy:config issue.field set value "accuracy"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.accuracy 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches -1..100 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.accuracy
execute if score #different gosh.en.tmp matches 1 run return 0
execute if score #v gosh.en.tmp matches 0.. run function gosh_enemy:internal/config/accuracy
data remove storage gosh_enemy:config issue.field
