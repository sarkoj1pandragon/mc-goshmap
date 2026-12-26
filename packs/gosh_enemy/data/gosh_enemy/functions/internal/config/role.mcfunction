# 血量按千分位、移速按十万分位换算。最高中间值为 1024000 × 1000 + 50。
data modify storage gosh_enemy:config issue.field set value "hp"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.hp 10000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10000..10240000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
scoreboard players operation #v gosh.en.tmp *= #hpMul gosh.en.tmp
scoreboard players add #v gosh.en.tmp 50
scoreboard players operation #v gosh.en.tmp /= #hundred gosh.en.tmp
execute unless score #v gosh.en.tmp matches 1000..1024000 run return 0
execute store result storage gosh_enemy:config row.hp double 0.001 run scoreboard players get #v gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "speed"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.speed 1000000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..1024000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
scoreboard players operation #v gosh.en.tmp *= #speedMul gosh.en.tmp
scoreboard players add #v gosh.en.tmp 50
scoreboard players operation #v gosh.en.tmp /= #hundred gosh.en.tmp
execute unless score #v gosh.en.tmp matches 1..102400 run return 0
execute store result storage gosh_enemy:config row.speed double 0.00001 run scoreboard players get #v gosh.en.tmp
scoreboard players operation #fastest gosh.en.tmp > #v gosh.en.tmp

data modify storage gosh_enemy:config issue.field set value "ammo"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.ammo 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..1024 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.ammo
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "chamber"
execute unless data storage gosh_enemy:config row{chamber:0b} unless data storage gosh_enemy:config row{chamber:1b} run return 0
data modify storage gosh_enemy:config issue.field set value "follow"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.follow 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..2048 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.follow
execute if score #different gosh.en.tmp matches 1 run return 0

function gosh_enemy:internal/config/combat_role
execute if data storage gosh_enemy:config issue.field run return 0

scoreboard players set #reactRole gosh.en.tmp 0
execute if data storage gosh_enemy:config issue{scope:"actors.RS-01"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-02"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-03"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-04"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-05"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-06"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-07"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-08"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-09"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-10"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-11"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-12"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-13"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-14"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-15"} run scoreboard players set #reactRole gosh.en.tmp 1
execute if score #reactRole gosh.en.tmp matches 1 run function gosh_enemy:internal/config/reaction
execute if score #reactRole gosh.en.tmp matches 1 if data storage gosh_enemy:config issue.field run return 0
execute if score #reactRole gosh.en.tmp matches 0 if data storage gosh_enemy:config row.reaction_ticks run data modify storage gosh_enemy:config issue.field set value "reaction_ticks"
execute if score #reactRole gosh.en.tmp matches 0 if data storage gosh_enemy:config row.reaction_ticks run return 0

execute if data storage gosh_enemy:config issue{scope:"actors.RS-06"} run function gosh_enemy:internal/config/close_sight
execute if data storage gosh_enemy:config issue.field run return 0

# 只有已有主动发现机制的角色需要独立视野。固定哨允许 0 继承，特殊路线必须指定。
scoreboard players set #sightMin gosh.en.tmp -1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-01"} run scoreboard players set #sightMin gosh.en.tmp 0
execute if data storage gosh_enemy:config issue{scope:"actors.RS-10"} run scoreboard players set #sightMin gosh.en.tmp 0
execute if data storage gosh_enemy:config issue{scope:"actors.RS-05"} run scoreboard players set #sightMin gosh.en.tmp 1
execute if data storage gosh_enemy:config issue{scope:"actors.RS-06"} run scoreboard players set #sightMin gosh.en.tmp 1
# 仅无线电手和广告牌点位有单独的追踪距离。
data modify storage gosh_enemy:config issue.field set value "route_follow"
execute unless score #sightMin gosh.en.tmp matches 1 if data storage gosh_enemy:config row.route_follow run return 0
execute if score #sightMin gosh.en.tmp matches 1 run function gosh_enemy:internal/config/route_follow
execute if score #sightMin gosh.en.tmp matches 1 if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config issue.field set value "sight"
execute if score #sightMin gosh.en.tmp matches -1 if data storage gosh_enemy:config row.sight run return 0
execute if score #sightMin gosh.en.tmp matches -1 run data remove storage gosh_enemy:config issue.field
execute if score #sightMin gosh.en.tmp matches -1 run return 0
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config row.sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config row.sight
execute if score #different gosh.en.tmp matches 1 run return 0
execute if score #v gosh.en.tmp < #sightMin gosh.en.tmp run return 0
data remove storage gosh_enemy:config issue.field
