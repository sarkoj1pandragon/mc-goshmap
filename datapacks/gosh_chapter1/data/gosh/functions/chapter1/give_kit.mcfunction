# ============================================================
# gosh:chapter1/give_kit —— 1.3 验收用：一条命令发齐 5 把枪 + 配件 + 备弹
# 用法：/function gosh:chapter1/give_kit      （自己）
#       /execute as @a run function gosh:chapter1/give_kit   （所有人）
# 说明：
#   - 枪的 NBT 字段全部对照 tacz-forge-1.20.1-1.2.0-hotfix2.jar 反编译结果，
#     不是猜的：GunId / GunCurrentAmmoCount / GunFireMode / HasBulletInBarrel /
#     Attachment<类型>（值是完整 ItemStack：id=tacz:attachment + tag.AttachmentId）。
#   - 弹药 AmmoId 必须带 tacz: 命名空间（bugs.md B-006）；30-06 是 tacz:30_06，
#     旧脚本里写的 tacz:308 是错的（bugs.md B-010）。
#   - 把枪丢到地上再捡起来，弹匣/配件都会保留（NBT 跟着物品走）。
# ============================================================

# 1. 栓动狙：M700 + 高倍镜（MK5HD）
give @s tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}}
# 2. 消音手枪：M9A4 + 消音器
give @s tacz:modern_kinetic_gun{GunId:"tacz:m9a4",GunCurrentAmmoCount:17,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}}}
# 3. SMG：HK MP5A5 + 消音器
give @s tacz:modern_kinetic_gun{GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b,AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}}}
# 4. 霰弹枪：M870
give @s tacz:modern_kinetic_gun{GunId:"tacz:m870",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b}
# 5. 步枪：AK47 + ACOG
give @s tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}}}

# 配套备弹（够打满 50 发验收）
give @s tacz:ammo{AmmoId:"tacz:30_06"} 30
give @s tacz:ammo{AmmoId:"tacz:9mm"} 180
give @s tacz:ammo{AmmoId:"tacz:12g"} 40
give @s tacz:ammo{AmmoId:"tacz:762x39"} 180

# 备用配件（可在改装台上自己换）
give @s tacz:attachment{AttachmentId:"tacz:scope_mk5hd"}
give @s tacz:attachment{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}
give @s tacz:attachment{AttachmentId:"tacz:muzzle_silencer_ursus"}
give @s tacz:attachment{AttachmentId:"tacz:scope_acog_ta31"}

tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"已发放 5 把枪 + 配件 + 备弹：","color":"green"},{"text":"狙击 M700 / 消音手枪 M9A4 / SMG MP5A5 / 霰弹 M870 / 步枪 AK47","color":"white"}]
