# 仅在所有字段、倍率结果和场景名额均有效时发布整份配置。提前返回时保留首个出错字段。
scoreboard players set #ten gosh.en.tmp 10
scoreboard players set #hundred gosh.en.tmp 100
data modify storage gosh_enemy:config issue.field set value "cap_normal"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.cap_normal 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..1024 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.cap_normal
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "cap_alarm"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.cap_alarm 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 0..1024 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.cap_alarm
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "sight"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.sight
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "patrol_sight"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.patrol_sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.patrol_sight
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "alert_sight"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.alert_sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.alert_sight
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "high_sight"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.high_sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.high_sight
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "high_alert_sight"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.high_alert_sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.high_alert_sight
execute if score #different gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:config issue.field set value "ambush_sight"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.ambush_sight 1
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:config cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #different gosh.en.tmp run data modify storage gosh_enemy:config cmp set from storage gosh_enemy:config draft.global.ambush_sight
execute if score #different gosh.en.tmp matches 1 run return 0

# 距离和倍率按百分位处理。多读一位再四舍五入，避免浮点数向下取整少一个单位。
data modify storage gosh_enemy:config issue.field set value "follow_normal"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.follow_normal 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1000..2048000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.follow_normal double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "follow_reinforce"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.follow_reinforce 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 1000..2048000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.follow_reinforce double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "hp_multiplier"
execute store success score #numeric gosh.en.tmp store result score #hpMul gosh.en.tmp run data get storage gosh_enemy:config draft.global.hp_multiplier 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #hpMul gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #hpMul gosh.en.tmp 5
scoreboard players operation #hpMul gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.hp_multiplier double 0.01 run scoreboard players get #hpMul gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "speed_multiplier"
execute store success score #numeric gosh.en.tmp store result score #speedMul gosh.en.tmp run data get storage gosh_enemy:config draft.global.speed_multiplier 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #speedMul gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #speedMul gosh.en.tmp 5
scoreboard players operation #speedMul gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.speed_multiplier double 0.01 run scoreboard players get #speedMul gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "difficulty_easy_hp"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.difficulty_easy_hp 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.difficulty_easy_hp double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "difficulty_easy_speed"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.difficulty_easy_speed 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.difficulty_easy_speed double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "difficulty_normal_hp"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.difficulty_normal_hp 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.difficulty_normal_hp double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "difficulty_normal_speed"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.difficulty_normal_speed 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.difficulty_normal_speed double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "difficulty_hard_hp"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.difficulty_hard_hp 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.difficulty_hard_hp double 0.01 run scoreboard players get #v gosh.en.tmp
data modify storage gosh_enemy:config issue.field set value "difficulty_hard_speed"
execute store success score #numeric gosh.en.tmp store result score #v gosh.en.tmp run data get storage gosh_enemy:config draft.global.difficulty_hard_speed 1000
execute unless score #numeric gosh.en.tmp matches 1 run return 0
execute unless score #v gosh.en.tmp matches 10..10000 run return 0
scoreboard players add #v gosh.en.tmp 5
scoreboard players operation #v gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:config draft.global.difficulty_hard_speed double 0.01 run scoreboard players get #v gosh.en.tmp

function gosh_enemy:internal/config/combat_global
execute if data storage gosh_enemy:config issue.field run return 0

# 复用调试接口的占用检查，不把候选值写进正在生效的 tuning。
data modify storage gosh_enemy:config issue.field set value "cap_normal / cap_alarm"
data modify storage gosh_enemy:work out set value {ok:1b}
data modify storage gosh_enemy:work limits set from storage gosh_enemy:config draft.global
function gosh_enemy:internal/tune/check_capacity
execute if data storage gosh_enemy:work out.scene run data modify storage gosh_enemy:config issue.scene set from storage gosh_enemy:work out.scene
execute unless data storage gosh_enemy:work out{ok:1b} run return 0

# 1.20.1 不支持函数宏，逐个绑定身份，共用 role 进行属性换算与校验。
scoreboard players set #fastest gosh.en.tmp 0
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-01",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-01 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-01
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-01 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-02",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-02 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-02
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-02 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-03",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-03 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-03
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-03 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-04",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-04 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-04
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-04 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-05",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-05 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-05
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-05 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-06",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-06 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-06
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-06 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-07",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-07 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-07
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-07 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-08",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-08 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-08
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-08 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-09",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-09 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-09
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-09 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-10",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-10 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-10
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-10 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-11",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-11 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-11
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-11 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-12",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-12 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-12
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-12 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-13",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-13 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-13
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-13 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-14",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-14 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-14
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-14 set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"actors.RS-15",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.actors.RS-15 run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.actors.RS-15
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.actors.RS-15 set from storage gosh_enemy:config row
# 只取已经乘过全局倍率的 15 个正式角色，测试角色不参与。保留整数精度，出场时再乘难度。
execute store result storage gosh_enemy:config draft.fastest int 1 run scoreboard players get #fastest gosh.en.tmp
data modify storage gosh_enemy:config issue set value {scope:"tests.sentry",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.tests.sentry run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.tests.sentry
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.tests.sentry set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"tests.smg",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.tests.smg run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.tests.smg
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.tests.smg set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"tests.heavy",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.tests.heavy run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.tests.heavy
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.tests.heavy set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"tests.lt",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.tests.lt run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.tests.lt
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.tests.lt set from storage gosh_enemy:config row
data modify storage gosh_enemy:config issue set value {scope:"tests.boss",field:"记录缺失"}
execute unless data storage gosh_enemy:config draft.tests.boss run return 0
data modify storage gosh_enemy:config row set from storage gosh_enemy:config draft.tests.boss
function gosh_enemy:internal/config/role
execute if data storage gosh_enemy:config issue.field run return 0
data modify storage gosh_enemy:config draft.tests.boss set from storage gosh_enemy:config row

data modify storage gosh_enemy:config active set from storage gosh_enemy:config draft
data remove storage gosh_enemy:config issue
