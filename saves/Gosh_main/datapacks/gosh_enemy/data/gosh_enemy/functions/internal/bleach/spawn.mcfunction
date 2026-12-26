# 复用正式模板、生命/难度、枪械校验、死亡乘客和全局成员号。临时记录不写入 field。
data modify storage gosh_enemy:work unit set value {actor_id:"RS-09",post:"roam"}
data modify storage gosh_enemy:work unit.pos set from storage gosh_enemy:state bleach.start.pos
data modify storage gosh_enemy:work unit.rot set from storage gosh_enemy:state bleach.start.rot
function gosh_enemy:internal/identity/check
execute if data storage gosh_enemy:work fail run return 0
# 先记住本次生成时 RS-09 自己的速度（含全局倍率和临时调参）。只有赶路才借用最高移速。
execute store result storage gosh_enemy:state bleach.base_speed int 1 run scoreboard players get #speed gosh.en.tmp
execute unless data storage gosh_enemy:state bleach.start{leg:9} if data storage gosh_enemy:config active.fastest store result score #speed gosh.en.tmp run data get storage gosh_enemy:config active.fastest
data modify storage gosh_enemy:work spec.gun.AttachmentMUZZLE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}}
data modify storage gosh_enemy:work spec.follow set value 8
data modify storage gosh_enemy:work req.scene set value "s2"
data modify storage gosh_enemy:work req.zone set value "bleach"
data modify storage gosh_enemy:work s set value {code:4,members:[]}
data modify storage gosh_enemy:work s.active_round set from storage gosh_enemy:state bleach.key.run_id
data modify storage gosh_enemy:work s.clear_epoch set from storage gosh_enemy:state bleach.key.visit
data modify storage gosh_enemy:work member set value {source:"bleach",slot:1}
scoreboard players set #scene gosh.en.tmp 4
scoreboard players set #zone gosh.en.tmp 0
execute store result score #round gosh.en.tmp run data get storage gosh_enemy:work s.active_round
execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:work s.clear_epoch
scoreboard players set #made gosh.en.tmp 0
function gosh_enemy:internal/spawn/attempt
execute unless score #made gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:state bleach.id set from storage gosh_enemy:work member.member_id
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned,scores={gosh.en.scene=4}] if score @s gosh.en.member = #id gosh.en.tmp at @s run function gosh_enemy:internal/bleach/bind
