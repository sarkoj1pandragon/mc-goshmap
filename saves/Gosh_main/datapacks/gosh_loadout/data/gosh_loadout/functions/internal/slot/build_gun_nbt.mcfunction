# 默认值用于新发和缺失实物。换配件时复制原 tag，只改所选字段。
execute if data storage gosh_loadout:work selection{id:1} run data modify storage gosh_loadout:work gun_nbt set value {GunId:"tacz:m700",GunCurrentAmmoCount:5,HasBulletInBarrel:1b,GunFireMode:"SEMI"}
execute if data storage gosh_loadout:work selection{id:2} run data modify storage gosh_loadout:work gun_nbt set value {GunId:"tacz:m9a4",GunCurrentAmmoCount:17,HasBulletInBarrel:1b,GunFireMode:"SEMI"}
execute if data storage gosh_loadout:work selection{id:3} run data modify storage gosh_loadout:work gun_nbt set value {GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30,HasBulletInBarrel:1b,GunFireMode:"AUTO"}
execute if data storage gosh_loadout:work selection{id:4} run data modify storage gosh_loadout:work gun_nbt set value {GunId:"tacz:m870",GunCurrentAmmoCount:5,HasBulletInBarrel:1b,GunFireMode:"SEMI"}
execute if data storage gosh_loadout:work selection{id:5} run data modify storage gosh_loadout:work gun_nbt set value {GunId:"tacz:ak47",GunCurrentAmmoCount:30,HasBulletInBarrel:1b,GunFireMode:"AUTO"}
execute if score #mode gosh.lo.tmp matches 2 if data storage gosh_loadout:work original.tag run data modify storage gosh_loadout:work gun_nbt set from storage gosh_loadout:work original.tag
data modify storage gosh_loadout:work gun_nbt.gosh_loadout_issued set value 1b
data modify storage gosh_loadout:work gun_nbt.AttachmentLock set value 1b
execute store result storage gosh_loadout:work gun_nbt.gosh_loadout_slot byte 1 run scoreboard players get #slot gosh.lo.tmp
scoreboard players set #do_muzzle gosh.lo.tmp 1
scoreboard players set #do_scope gosh.lo.tmp 1
execute if score #mode gosh.lo.tmp matches 2 if data storage gosh_loadout:work original.tag if score #option gosh.lo.tmp matches 6 run scoreboard players set #do_scope gosh.lo.tmp 0
execute if score #mode gosh.lo.tmp matches 2 if data storage gosh_loadout:work original.tag if score #option gosh.lo.tmp matches 7 run scoreboard players set #do_muzzle gosh.lo.tmp 0
execute if score #do_muzzle gosh.lo.tmp matches 1 run data remove storage gosh_loadout:work gun_nbt.AttachmentMUZZLE
execute if score #do_scope gosh.lo.tmp matches 1 run data remove storage gosh_loadout:work gun_nbt.AttachmentSCOPE
execute if score #do_muzzle gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:1,muzzle:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentMUZZLE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}}
execute if score #do_muzzle gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:2,muzzle:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentMUZZLE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}}
execute if score #do_muzzle gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:3,muzzle:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentMUZZLE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}}
execute if score #do_muzzle gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:4,muzzle:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentMUZZLE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_sg"}}
execute if score #do_muzzle gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:5,muzzle:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentMUZZLE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_socom_rc1"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:1,scope:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_lpvo_1_6"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:1,scope:2} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:2,scope:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_rmr_dot"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:3,scope:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_t2"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:3,scope:2} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_uh1"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:5,scope:1} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_okp7"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:5,scope:2} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}}
execute if score #do_scope gosh.lo.tmp matches 1 if data storage gosh_loadout:work selection{id:5,scope:3} run data modify storage gosh_loadout:work gun_nbt.AttachmentSCOPE set value {id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_uh1"}}
