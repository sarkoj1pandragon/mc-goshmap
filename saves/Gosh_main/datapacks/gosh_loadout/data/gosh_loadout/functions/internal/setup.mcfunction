# 仅初始化缺失的持久字段。tier 1 / 2 / 3 对应充裕 / 标准 / 紧凑。
scoreboard objectives add gosh.lo.tmp dummy
scoreboard objectives add gosh.lo.session dummy
scoreboard objectives add gosh_lo trigger
scoreboard players reset * gosh.lo.tmp
execute unless data storage gosh_loadout:state slots run data modify storage gosh_loadout:state slots set value {s1:{id:0,muzzle:0,scope:0},s2:{id:0,muzzle:0,scope:0}}
execute unless data storage gosh_loadout:state tier run data modify storage gosh_loadout:state tier set value 2
execute unless data storage gosh_loadout:state locked run data modify storage gosh_loadout:state locked set value 0b
function gosh_loadout:internal/ammo/ensure_quotas
scoreboard players set #minus gosh.lo.tmp -1
scoreboard players set #cap36 gosh.lo.tmp 36
scoreboard players set #cap60 gosh.lo.tmp 60
data modify storage gosh_loadout:runtime rack set value {}
data modify storage gosh_loadout:runtime rack.g1 set value {id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:m700",GunCurrentAmmoCount:5,HasBulletInBarrel:1b,GunFireMode:"SEMI",AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}},AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}}}
data modify storage gosh_loadout:runtime rack.g2 set value {id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:m9a4",GunCurrentAmmoCount:17,HasBulletInBarrel:1b,GunFireMode:"SEMI",AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}},AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_rmr_dot"}}}}
data modify storage gosh_loadout:runtime rack.g3 set value {id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30,HasBulletInBarrel:1b,GunFireMode:"AUTO",AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}},AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_t2"}}}}
data modify storage gosh_loadout:runtime rack.g4 set value {id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:m870",GunCurrentAmmoCount:5,HasBulletInBarrel:1b,GunFireMode:"SEMI"}}
data modify storage gosh_loadout:runtime rack.g5 set value {id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:ak47",GunCurrentAmmoCount:30,HasBulletInBarrel:1b,GunFireMode:"AUTO",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}}}}
data remove storage gosh_loadout:work req
function gosh_loadout:internal/settle/cleanup
