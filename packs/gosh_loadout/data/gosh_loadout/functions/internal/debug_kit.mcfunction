# 管理员靶场包不加锁，不附带正式配装标记，不参与出车检查。
give @s tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,HasBulletInBarrel:1b,GunFireMode:"SEMI",AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}},AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}} 1
give @s tacz:modern_kinetic_gun{GunId:"tacz:m9a4",GunCurrentAmmoCount:17,HasBulletInBarrel:1b,GunFireMode:"SEMI",AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}},AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_rmr_dot"}}} 1
give @s tacz:modern_kinetic_gun{GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30,HasBulletInBarrel:1b,GunFireMode:"AUTO",AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}},AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:sight_t2"}}} 1
give @s tacz:modern_kinetic_gun{GunId:"tacz:m870",GunCurrentAmmoCount:5,HasBulletInBarrel:1b,GunFireMode:"SEMI"} 1
give @s tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,HasBulletInBarrel:1b,GunFireMode:"AUTO",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}}} 1
give @s tacz:ammo{AmmoId:"tacz:30_06"} 36
give @s tacz:ammo{AmmoId:"tacz:9mm"} 60
give @s tacz:ammo{AmmoId:"tacz:9mm"} 60
give @s tacz:ammo{AmmoId:"tacz:12g"} 36
give @s tacz:ammo{AmmoId:"tacz:762x39"} 60
give @s tacz:ammo{AmmoId:"tacz:762x39"} 60
give @s tacz:attachment{AttachmentId:"tacz:muzzle_silencer_phantom_s1"} 1
give @s tacz:attachment{AttachmentId:"tacz:muzzle_silencer_socom_rc1"} 1
give @s tacz:attachment{AttachmentId:"tacz:scope_lpvo_1_6"} 1
give @s tacz:attachment{AttachmentId:"tacz:sight_okp7"} 1
data modify storage gosh_protocol:call result set value {ok:1b}
tellraw @s {"text":"已发放调试套装，不会更改正式配装。","color":"aqua"}
