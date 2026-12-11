# ============================================================
# gosh:chapter1/safehouse_kit —— 安全屋模块本体（自动生成，方块部分请勿手改）
#
# 由 `tools/snapshot_safehouse.py` 从存档快照生成，再由 `tools/make_module.py`
# 转成**锚点相对坐标**（所有 ~ 都相对 tag=gosh.anchor 的 marker），
# 所以可以在任何世界、任何坐标把整间房子拼出来：
#
#   /function gosh:module/place     # 放在你脚下 + 设出生点 + 送到北门外
#
# 快照来源：saves\新的世界，范围 x -8..8, y 0..8, z -8..7，2026-12-11 17:03
# 统计：573 个非空气方块 / 14 个方块实体 / 72 条命令（已剔除地形杂物）
#
# 手改安全屋之后重新生成（两步）：
#   tools\py.cmd tools\snapshot_safehouse.py      # 从存档快照成绝对坐标
#   tools\py.cmd tools\make_module.py --fix       # 转成锚点相对
# ============================================================

# --- 1. 清场（比快照范围大一圈，避免残留）---
fill ~-10 ~ ~-10 ~10 ~10 ~9 minecraft:air

fill ~-2 ~ ~-8 ~1 ~ ~-7 minecraft:smooth_stone
fill ~-6 ~ ~-6 ~6 ~ ~5 minecraft:smooth_stone
fill ~-6 ~1 ~-6 ~-2 ~1 ~-6 minecraft:light_gray_concrete
setblock ~-1 ~1 ~-6 minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock ~ ~1 ~-6 minecraft:dark_oak_door[facing=north,half=lower,hinge=right,open=false,powered=false]
fill ~1 ~1 ~-6 ~6 ~1 ~-6 minecraft:light_gray_concrete
fill ~-6 ~1 ~-5 ~-6 ~1 ~4 minecraft:light_gray_concrete
fill ~6 ~1 ~-5 ~6 ~1 ~4 minecraft:light_gray_concrete
setblock ~-2 ~1 ~-4 tacz:target[facing=north,half=lower,power=0,stand=true]
setblock ~2 ~1 ~-4 tacz:target[facing=north,half=lower,power=0,stand=true]
setblock ~-5 ~1 ~-3 tacz:gun_pegboard[dyed=false,facing=east,shape=straight]
setblock ~5 ~1 ~-3 tacz:gun_display_case[down=false,facing=west,left=false,locked=true,right=false,up=false]
setblock ~-5 ~1 ~-2 tacz:workbench_a[facing=east]
setblock ~-5 ~1 ~-1 tacz:workbench_c[facing=east,half=lower]
setblock ~5 ~1 ~-1 tacz:gun_display_case[down=false,facing=west,left=false,locked=true,right=false,up=false]
setblock ~-5 ~1 ~ tacz:gun_pegboard[dyed=false,facing=east,shape=straight]
setblock ~-5 ~1 ~1 tacz:gun_smith_table[facing=north,part=head]
setblock ~5 ~1 ~1 tacz:gun_display_case[down=false,facing=west,left=false,locked=false,right=false,up=false]
setblock ~-5 ~1 ~2 tacz:gun_smith_table[facing=north,part=foot]
setblock ~-5 ~1 ~3 tacz:gun_pegboard[dyed=false,facing=east,shape=straight]
setblock ~2 ~1 ~3 minecraft:oak_sign[rotation=4,waterlogged=false]
setblock ~3 ~1 ~3 minecraft:chest[facing=north,type=single,waterlogged=false]
setblock ~4 ~1 ~3 minecraft:oak_sign[rotation=12,waterlogged=false]
setblock ~5 ~1 ~3 tacz:ammo_storage[facing=north]
setblock ~5 ~1 ~4 tacz:ammo_storage_gold[facing=north]
fill ~-6 ~1 ~5 ~6 ~1 ~5 minecraft:light_gray_concrete
fill ~-6 ~2 ~-6 ~-2 ~2 ~-6 minecraft:light_gray_concrete
setblock ~-1 ~2 ~-6 minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock ~ ~2 ~-6 minecraft:dark_oak_door[facing=north,half=upper,hinge=right,open=false,powered=false]
fill ~1 ~2 ~-6 ~6 ~2 ~-6 minecraft:light_gray_concrete
fill ~-6 ~2 ~-5 ~-6 ~2 ~-4 minecraft:light_gray_concrete
fill ~6 ~2 ~-5 ~6 ~2 ~-4 minecraft:light_gray_concrete
fill ~-6 ~2 ~-3 ~-6 ~2 ~2 minecraft:glass
fill ~6 ~2 ~-3 ~6 ~2 ~2 minecraft:glass
setblock ~-5 ~2 ~-1 tacz:workbench_c[facing=east,half=upper]
fill ~-6 ~2 ~3 ~-6 ~2 ~4 minecraft:light_gray_concrete
fill ~6 ~2 ~3 ~6 ~2 ~4 minecraft:light_gray_concrete
fill ~-6 ~2 ~5 ~6 ~2 ~5 minecraft:light_gray_concrete
fill ~-6 ~3 ~-6 ~6 ~3 ~-6 minecraft:light_gray_concrete
fill ~-6 ~3 ~-5 ~-6 ~3 ~-4 minecraft:light_gray_concrete
fill ~6 ~3 ~-5 ~6 ~3 ~-4 minecraft:light_gray_concrete
fill ~-6 ~3 ~-3 ~-6 ~3 ~2 minecraft:glass
fill ~6 ~3 ~-3 ~6 ~3 ~2 minecraft:glass
fill ~-6 ~3 ~3 ~-6 ~3 ~4 minecraft:light_gray_concrete
fill ~6 ~3 ~3 ~6 ~3 ~4 minecraft:light_gray_concrete
fill ~-6 ~3 ~5 ~6 ~3 ~5 minecraft:light_gray_concrete
fill ~-6 ~4 ~-6 ~6 ~4 ~-6 minecraft:light_gray_concrete
fill ~-6 ~4 ~-5 ~-6 ~4 ~4 minecraft:light_gray_concrete
fill ~6 ~4 ~-5 ~6 ~4 ~4 minecraft:light_gray_concrete
fill ~-6 ~4 ~5 ~6 ~4 ~5 minecraft:light_gray_concrete
fill ~-6 ~5 ~-6 ~6 ~5 ~-6 minecraft:light_gray_concrete
fill ~-6 ~5 ~-5 ~-6 ~5 ~4 minecraft:light_gray_concrete
fill ~6 ~5 ~-5 ~6 ~5 ~4 minecraft:light_gray_concrete
setblock ~-3 ~5 ~-2 minecraft:sea_lantern
setblock ~ ~5 ~-2 minecraft:sea_lantern
setblock ~3 ~5 ~-2 minecraft:sea_lantern
fill ~-6 ~5 ~5 ~6 ~5 ~5 minecraft:light_gray_concrete
fill ~-6 ~6 ~-6 ~6 ~6 ~5 minecraft:light_gray_concrete
data merge block ~-5 ~1 ~-3 {SlotShape:straight,Items:[],Rotations:[0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b]}
data merge block ~-5 ~1 ~-2 {BlockId:"tacz:ammo_workbench"}
data merge block ~-5 ~1 ~-1 {BlockId:"tacz:attachment_workbench"}
data merge block ~-5 ~1 ~ {SlotShape:straight,Items:[],Rotations:[0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b]}
data merge block ~-5 ~1 ~2 {BlockId:"tacz:gun_smith_table"}
data merge block ~-5 ~1 ~3 {SlotShape:straight,Items:[],Rotations:[0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b]}
data merge block ~2 ~1 ~3 {back_text:{has_glowing_text:0b,color:black,messages:['{"text":""}','{"text":""}','{"text":""}','{"text":""}']},is_waxed:0b,front_text:{has_glowing_text:0b,color:black,messages:['{"color":"black","text":"补给箱：5 把枪 + 弹药"}','{"color":"dark_gray","text":"枪：狙 / 手枪 / SMG / 霰弹 / 步枪"}','{"color":"dark_green","text":"一键全拿：/function gosh:chapter1/give_kit"}','{"color":"dark_gray","text":"打墙不掉块（TaCZ common 已关）"}']}}
data merge block ~3 ~1 ~3 {Items:[{Slot:0b,id:"tacz:modern_kinetic_gun",Count:1b,tag:{HasBulletInBarrel:1b,GunFireMode:SEMI,GunId:"tacz:m700",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}},GunCurrentAmmoCount:5}},{Slot:1b,id:"tacz:modern_kinetic_gun",Count:1b,tag:{AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}},HasBulletInBarrel:1b,GunFireMode:SEMI,GunId:"tacz:m9a4",GunCurrentAmmoCount:17}},{Slot:2b,id:"tacz:modern_kinetic_gun",Count:1b,tag:{AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}},HasBulletInBarrel:1b,GunFireMode:AUTO,GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30}},{Slot:3b,id:"tacz:modern_kinetic_gun",Count:1b,tag:{HasBulletInBarrel:1b,GunFireMode:SEMI,GunId:"tacz:m870",GunCurrentAmmoCount:5}},{Slot:4b,id:"tacz:modern_kinetic_gun",Count:1b,tag:{HasBulletInBarrel:1b,GunFireMode:AUTO,GunId:"tacz:ak47",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}},GunCurrentAmmoCount:30}},{Slot:5b,id:"tacz:ammo",Count:36b,tag:{AmmoId:"tacz:30_06"}},{Slot:6b,id:"tacz:ammo",Count:60b,tag:{AmmoId:"tacz:9mm"}},{Slot:7b,id:"tacz:ammo",Count:36b,tag:{AmmoId:"tacz:12g"}},{Slot:8b,id:"tacz:ammo",Count:60b,tag:{AmmoId:"tacz:762x39"}},{Slot:9b,id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}},{Slot:10b,id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}},{Slot:11b,id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}},{Slot:12b,id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}},{Slot:13b,id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}}]}
data merge block ~4 ~1 ~3 {back_text:{has_glowing_text:0b,color:black,messages:['{"text":""}','{"text":""}','{"text":""}','{"text":""}']},is_waxed:0b,front_text:{has_glowing_text:0b,color:black,messages:['{"color":"black","text":"武器展示区"}','{"color":"dark_gray","text":"东墙：3 个武器展示柜"}','{"color":"dark_gray","text":"西墙：3 块挂板（潜行+空手解锁）"}','{"color":"dark_gray","text":"潜行右键可锁定 / 解锁"}']}}
data merge block ~5 ~1 ~-3 {Items:[{Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{HasBulletInBarrel:1b,GunFireMode:SEMI,GunId:"tacz:m700",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}},GunCurrentAmmoCount:5}},Slot:0b},{Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}},HasBulletInBarrel:1b,GunFireMode:SEMI,GunId:"tacz:m9a4",GunCurrentAmmoCount:17}},Slot:1b}],Rotations:[0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b]}
data merge block ~5 ~1 ~-1 {Items:[{Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{HasBulletInBarrel:1b,GunFireMode:AUTO,GunId:"tacz:ak47",AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}},GunCurrentAmmoCount:30}},Slot:0b}],Rotations:[0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b]}
data merge block ~5 ~1 ~1 {Items:[{Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}},HasBulletInBarrel:1b,GunFireMode:AUTO,GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30}},Slot:0b},{Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{HasBulletInBarrel:1b,GunFireMode:SEMI,GunId:"tacz:m870",GunCurrentAmmoCount:5}},Slot:1b}],Rotations:[0b,1b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b,0b]}
data merge block ~5 ~1 ~3 {Entries:[]}
data merge block ~5 ~1 ~4 {Entries:[]}
