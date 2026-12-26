execute unless data entity @s {templateInitialized:1b,HandItems:[{id:"tacz:modern_kinetic_gun"}]} run return 0
execute unless data entity @s template run return 0
data modify storage gosh_enemy:work cmp set from entity @s template
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.template
execute if score #diff gosh.en.tmp matches 1 run return 0
execute unless data entity @s HandItems[0].tag.GunId run return 0
# 兼容实例旧模板，仅将 RS-06 的原配 MP5 换为目录中的狙击枪，再走常规校验。
execute if data storage gosh_enemy:work spec{template:"rs_06_spider"} if data entity @s HandItems[0].tag{GunId:"tacz:hk_mp5a5"} run data modify entity @s HandItems[0].tag set from storage gosh_enemy:work spec.gun
data modify storage gosh_enemy:work cmp set from entity @s HandItems[0].tag.GunId
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.gun.GunId
# 冲锋兵白盒复用已验证的哨兵模板。模板初始枪械是 Glock，随后会在本函数中改写为 MP5，
# 因此不能在改写前要求模板枪械已经等于白盒目标枪械。
execute if score #diff gosh.en.tmp matches 1 unless data storage gosh_enemy:work unit{test_role:"smg"} unless data storage gosh_enemy:work unit{test_role:"heavy"} unless data storage gosh_enemy:work unit{test_role:"lt"} unless data storage gosh_enemy:work unit{test_role:"boss"} run return 0
data modify entity @s Rotation set from storage gosh_enemy:work unit.rot
execute unless data entity @s Pos run return 0
data modify storage gosh_enemy:work cmp set from entity @s Pos
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.pos
execute if score #diff gosh.en.tmp matches 1 run return 0
execute unless data entity @s Rotation run return 0
data modify storage gosh_enemy:work cmp set from entity @s Rotation
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work unit.rot
execute if score #diff gosh.en.tmp matches 1 run return 0
data modify entity @s HandItems[0].tag merge from storage gosh_enemy:work spec.gun
data merge entity @s {CanPickUpLoot:0b,PersistenceRequired:1b,HandDropChances:[0f,0f],ArmorDropChances:[0f,0f,0f,0f]}
data modify entity @s CustomName set from storage gosh_enemy:work spec.custom
execute if data storage gosh_enemy:work unit.special_drop unless data storage gosh_enemy:work unit{special_drop:""} run data modify storage gosh_enemy:work spec.loot set from storage gosh_enemy:work unit.special_drop
data modify entity @s DeathLootTable set from storage gosh_enemy:work spec.loot
# 先创建属性实例，再写 double Base，最后写 float Health。
attribute @s minecraft:generic.max_health base set 20
attribute @s minecraft:generic.follow_range base set 28
attribute @s minecraft:generic.movement_speed base set 0
data modify storage gosh_enemy:work follow set from storage gosh_enemy:state tuning.follow_normal
execute if data storage gosh_enemy:work unit.patrol if data storage gosh_enemy:work unit{actor_id:"RS-05"} unless data storage gosh_enemy:work spec{route_follow:0} store result storage gosh_enemy:work follow double 1 run data get storage gosh_enemy:work spec.route_follow
execute if data storage gosh_enemy:work s{code:3} if data storage gosh_enemy:work member{source:"point"} if data storage gosh_enemy:work unit{actor_id:"RS-06"} if data storage gosh_enemy:work unit.watch_z unless data storage gosh_enemy:work spec{route_follow:0} store result storage gosh_enemy:work follow double 1 run data get storage gosh_enemy:work spec.route_follow
execute if data storage gosh_enemy:work member{source:"wave"} run data modify storage gosh_enemy:work follow set from storage gosh_enemy:state tuning.follow_reinforce
# 角色追踪距离为 0 时沿用对应来源的全局设置。
execute unless data storage gosh_enemy:work spec{follow:0} store result storage gosh_enemy:work follow double 1 run data get storage gosh_enemy:work spec.follow
execute if data storage gosh_enemy:work unit.actor_id run function gosh_enemy:internal/difficulty/apply
execute store result entity @s Attributes[{Name:"minecraft:generic.max_health"}].Base double 0.001 run scoreboard players get #hp gosh.en.tmp
data modify entity @s Attributes[{Name:"minecraft:generic.follow_range"}].Base set from storage gosh_enemy:work follow
execute store result entity @s Health float 0.001 run scoreboard players get #hp gosh.en.tmp
scoreboard players operation @s gosh.en.speed = #speed gosh.en.tmp
execute if data storage gosh_enemy:work unit{post:"roam"} store result entity @s Attributes[{Name:"minecraft:generic.movement_speed"}].Base double 0.00001 run scoreboard players get #speed gosh.en.tmp
execute if data storage gosh_enemy:work unit{post:"guard"} run tag @s add gosh.en.guard
execute if data storage gosh_enemy:work unit{post:"hold"} run tag @s add gosh.en.hold
execute if data storage gosh_enemy:work unit{post:"roam"} run tag @s add gosh.en.roam
execute if data storage gosh_enemy:work member{source:"wave"} at @s if entity @p[distance=..128] run function gosh_enemy:internal/wave/guide
execute unless data entity @s {PersistenceRequired:1b,HandDropChances:[0f,0f],ArmorDropChances:[0f,0f,0f,0f]} run return 0
execute unless data entity @s HandItems[0].tag.GunCurrentAmmoCount run return 0
data modify storage gosh_enemy:work cmp set from entity @s HandItems[0].tag.GunCurrentAmmoCount
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.gun.GunCurrentAmmoCount
execute if score #diff gosh.en.tmp matches 1 run return 0
execute unless data entity @s HandItems[0].tag.HasBulletInBarrel run return 0
data modify storage gosh_enemy:work cmp set from entity @s HandItems[0].tag.HasBulletInBarrel
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.gun.HasBulletInBarrel
execute if score #diff gosh.en.tmp matches 1 run return 0
execute unless data entity @s HandItems[0].tag.GunFireMode run return 0
data modify storage gosh_enemy:work cmp set from entity @s HandItems[0].tag.GunFireMode
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.gun.GunFireMode
execute if score #diff gosh.en.tmp matches 1 run return 0
execute unless data entity @s DeathLootTable run return 0
data modify storage gosh_enemy:work cmp set from entity @s DeathLootTable
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work spec.loot
execute if score #diff gosh.en.tmp matches 1 run return 0
execute store result score #actual gosh.en.tmp run data get entity @s Health 1000
scoreboard players operation #actual gosh.en.tmp -= #hp gosh.en.tmp
execute unless score #actual gosh.en.tmp matches -1..1 run return 0
function gosh_enemy:internal/spawn/verify
execute unless score #verified gosh.en.tmp matches 1 run return 0
execute store result score #id gosh.en.tmp run data get storage gosh_enemy:state last_id
execute if score #id gosh.en.tmp matches 2147483647 run return 0
scoreboard players add #id gosh.en.tmp 1
scoreboard players operation @s gosh.en.scene = #scene gosh.en.tmp
scoreboard players operation @s gosh.en.zone = #zone gosh.en.tmp
scoreboard players operation @s gosh.en.round = #round gosh.en.tmp
scoreboard players operation @s gosh.en.epoch = #epoch gosh.en.tmp
scoreboard players operation @s gosh.en.member = #id gosh.en.tmp
# 死亡动画期间 @e 排除死者。保留无碰撞乘客，下一 tick 经 on vehicle 确认。
scoreboard players set #mounted gosh.en.tmp 0
execute at @s summon minecraft:marker run function gosh_enemy:internal/entity/mount
execute unless score #mounted gosh.en.tmp matches 1 run return 0
tag @s add gosh.en.owned
data modify storage gosh_enemy:config identity set from storage gosh_enemy:work unit
function gosh_enemy:internal/combat/bind
function gosh_enemy:internal/combat/refresh
tag @s add gosh.enemy
execute if data storage gosh_enemy:work member{source:"wave"} run tag @s add gosh.en.wave
execute if data storage gosh_enemy:work member{source:"point"} if data storage gosh_enemy:work unit.actor_id run tag @s add gosh.en.actor
# 单点测试与正式普通点共用烟哨身份，供换弹躲避补丁识别。视野门槛仍只在正式点分配。
execute if entity @s[tag=gosh.en.actor] if data storage gosh_enemy:work unit{actor_id:"RS-01"} run tag @s add gosh.en.smoke
execute if data storage gosh_enemy:work unit{actor_id:"RS-07"} run tag @s add gosh.elite
execute if data storage gosh_enemy:work unit{actor_id:"RS-09"} run tag @s add gosh.elite
execute if data storage gosh_enemy:work unit{actor_id:"RS-14"} run tag @s add gosh.elite
execute if data storage gosh_enemy:work unit{actor_id:"RS-15"} run tag @s add gosh.elite
execute if data storage gosh_enemy:work unit{actor_id:"RS-15"} run tag @s add gosh.boss
execute if data storage gosh_enemy:work unit{test_role:"boss"} run tag @s add gosh.elite
data modify storage gosh_enemy:work member.status set value "occupied"
data modify storage gosh_enemy:work member.UUID set from entity @s UUID
execute store result storage gosh_enemy:work member.member_id int 1 run scoreboard players get #id gosh.en.tmp
data modify storage gosh_enemy:work member.scene set from storage gosh_enemy:work req.scene
data modify storage gosh_enemy:work member.zone set from storage gosh_enemy:work req.zone
data modify storage gosh_enemy:work member.round set from storage gosh_enemy:work s.active_round
data modify storage gosh_enemy:work member.clear_epoch set from storage gosh_enemy:work s.clear_epoch
execute if data storage gosh_enemy:work s{code:3} run data modify storage gosh_enemy:work member.zone_epoch set from storage gosh_enemy:work s.context.zone_epoch
data modify storage gosh_enemy:work member.post set from storage gosh_enemy:work unit.post
data modify storage gosh_enemy:work member.actor_id set from storage gosh_enemy:work unit.actor_id
data modify storage gosh_enemy:work member.test_role set from storage gosh_enemy:work unit.test_role
execute if data storage gosh_enemy:work s{code:3} if data storage gosh_enemy:work member{source:"point"} run function gosh_enemy:internal/sight/assign
# 战斗或搜索期间入场的站岗者同样解锁。定点岗保持锁速。
execute if data storage gosh_enemy:work s{code:3} if data storage gosh_enemy:work s.alert if entity @s[tag=gosh.en.guard] run function gosh_enemy:internal/entity/unlock
tag @s remove gosh.en.init
data remove storage gosh_enemy:work fail
