execute unless data storage gosh_enemy:work req.key.run_id run return 0
execute unless data storage gosh_enemy:work req.key.visit run return 0
execute unless data storage gosh_enemy:work req{stage:30} unless data storage gosh_enemy:work req{stage:40} unless data storage gosh_enemy:work req{stage:50} run return 0
data modify storage gosh_enemy:work cmp set value {}
data modify storage gosh_enemy:work cmp set from storage gosh_enemy:state bleach.key
execute store success score #changed gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.key
execute if score #changed gosh.en.tmp matches 1 if data storage gosh_enemy:state bleach run function gosh_enemy:internal/bleach/stop
# 正常拿到账本可以保留追兵，跳到或重试撤离点不再生成。
execute unless data storage gosh_enemy:state bleach if data storage gosh_enemy:work req{stage:50} run return 0
# 旧存档已经破门时，不在安装或重载的那一刻补一名刺客。重试 CP-40 会恢复为未破门。
execute unless data storage gosh_enemy:state bleach if data storage gosh_enemy:work req{breached:1b} run return 0
execute unless data storage gosh_enemy:state bleach run function gosh_enemy:internal/bleach/begin
execute if data storage gosh_enemy:state bleach.tickets run scoreboard players remove #bleachTTL gosh.en.tmp 1
execute if data storage gosh_enemy:state bleach.tickets if score #bleachTTL gosh.en.tmp matches ..0 run function gosh_enemy:internal/bleach/release
data modify storage gosh_enemy:work out set value {ok:1b,doors:{}}
execute if data storage gosh_enemy:work req{breached:1b} run data modify storage gosh_enemy:state bleach.breached set value 1b
execute unless data storage gosh_enemy:state bleach.id unless data storage gosh_enemy:state bleach.start{dead:1b} run function gosh_enemy:internal/bleach/spawn
# 仅在真正通过正门或西门时捕获一次。死亡乘客可能在本 tick 稍后才由常规监听器处理。
execute if data storage gosh_enemy:work req{capture:1b} as @e[type=minecraft:marker,tag=gosh.en.watch] on vehicle if data entity @s {Health:0f,Tags:["gosh.en.bleach"]} run function gosh_enemy:internal/bleach/death
execute if data storage gosh_enemy:work req{capture:1b} run data modify storage gosh_enemy:work out.snapshot set from storage gosh_enemy:state bleach.start
execute if data storage gosh_enemy:state bleach.start{dead:1b} run return 0
execute unless data storage gosh_enemy:state bleach.id run data modify storage gosh_enemy:work out.ok set value 0b
execute unless data storage gosh_enemy:state bleach.id run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work fail
execute unless data storage gosh_enemy:state bleach.id run return 0
execute store result score #bleachId gosh.en.tmp run data get storage gosh_enemy:state bleach.id
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned,tag=gosh.en.bleach] if score @s gosh.en.member = #bleachId gosh.en.tmp at @s run function gosh_enemy:internal/bleach/report
