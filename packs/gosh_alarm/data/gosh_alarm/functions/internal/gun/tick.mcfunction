# 单人，调用者每刻先清 #shot。只比较相邻两刻同一玩家、同一快捷栏和同一支枪。
# 章内切区、重试、重载时由调用者移除整个 gun，不能把补发或跳关当成开火。
execute unless entity @s[type=minecraft:player,gamemode=!creative,gamemode=!spectator] run return 0
data remove storage gosh_alarm:runtime gun.held
data modify storage gosh_alarm:runtime gun.held set from entity @s SelectedItem
execute unless data storage gosh_alarm:runtime gun.held{id:"tacz:modern_kinetic_gun"} run return 0
execute unless data storage gosh_alarm:runtime gun.held.tag.GunCurrentAmmoCount run return 0
execute unless data storage gosh_alarm:runtime gun.held.tag.HasBulletInBarrel run return 0

# 接收第一章五把配装枪和场景一彩蛋 SPAS-12。配件读手中实物，不依赖配装包私有存储。
execute unless data storage gosh_alarm:runtime gun.held.tag{GunId:"tacz:m700"} unless data storage gosh_alarm:runtime gun.held.tag{GunId:"tacz:m9a4"} unless data storage gosh_alarm:runtime gun.held.tag{GunId:"tacz:hk_mp5a5"} unless data storage gosh_alarm:runtime gun.held.tag{GunId:"tacz:m870"} unless data storage gosh_alarm:runtime gun.held.tag{GunId:"tacz:ak47"} unless data storage gosh_alarm:runtime gun.held.tag{GunId:"tacz:spas_12"} run return 0
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE run function gosh_alarm:internal/gun/muzzle
execute if data storage gosh_alarm:runtime gun.held{quiet:1b} run return 0

# TaCZ 把膛内那一发单列。手动枪机打响时膛空，拉栓时弹匣减一、膛内加一，总量不变。
execute store result score #gunTotal gosh.al.tmp run data get storage gosh_alarm:runtime gun.held.tag.GunCurrentAmmoCount
execute if data storage gosh_alarm:runtime gun.held.tag{HasBulletInBarrel:1b} run scoreboard players add #gunTotal gosh.al.tmp 1
execute store result score #gunTime gosh.al.tmp run time query gametime
data modify storage gosh_alarm:runtime gun.key set value {}
data modify storage gosh_alarm:runtime gun.key.owner set from entity @s UUID
data modify storage gosh_alarm:runtime gun.key.slot set from entity @s SelectedItemSlot
data modify storage gosh_alarm:runtime gun.key.id set from storage gosh_alarm:runtime gun.held.tag.GunId
execute if data storage gosh_alarm:runtime gun.held.tag.gosh_loadout_slot run data modify storage gosh_alarm:runtime gun.key.issued set from storage gosh_alarm:runtime gun.held.tag.gosh_loadout_slot
execute if data storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag.AttachmentId run data modify storage gosh_alarm:runtime gun.key.muzzle set from storage gosh_alarm:runtime gun.held.tag.AttachmentMUZZLE.tag.AttachmentId
execute store success score #gunChanged gosh.al.tmp run data modify storage gosh_alarm:runtime gun.last set from storage gosh_alarm:runtime gun.key
execute if score #gunChanged gosh.al.tmp matches 0 if data storage gosh_alarm:runtime gun{loaded:1b} run function gosh_alarm:internal/gun/compare

# 首次采样、换弹和换枪都只更新基线。空枪、消音、空手和离线造成的采样间隔由 next 排除。
scoreboard players add #gunTime gosh.al.tmp 1
execute store result storage gosh_alarm:runtime gun.next int 1 run scoreboard players get #gunTime gosh.al.tmp
execute store result storage gosh_alarm:runtime gun.total int 1 run scoreboard players get #gunTotal gosh.al.tmp
data modify storage gosh_alarm:runtime gun.loaded set from storage gosh_alarm:runtime gun.held.tag.HasBulletInBarrel
