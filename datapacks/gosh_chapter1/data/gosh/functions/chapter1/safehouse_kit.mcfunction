# ============================================================
# gosh:chapter1/safehouse_kit —— 安全屋（Phase 1 白盒版 / 1.3 完成态）
# 位置：以 (0,0,0) 为中心，内空 11(x) × 5(y) × 10(z)，门朝北 (z-)
# 地面：地板与外部地面同高（都在 y=0），从门口平走进来，不用跳台阶
# 调用：/function gosh:debug/build_safehouse
# 注意：会清空 (0,0,0) 周围 13×7×12 的方块
#
# 1.3 交付内容：
#   - 展示点：东墙 3 个武器展示柜（柜里放好 5 把枪）+ 西墙 3 块挂板（装饰，留空）
#   - 补给箱：5 把枪 + 配套弹药 + 配件（一把拿全，见 gosh:chapter1/give_kit）
#   - 弹药库 / 枪械改装台 / 训练靶 / 门
# ============================================================

# --- 1. 清场 ---
fill -6 0 -6 6 6 5 minecraft:air

# --- 2. 地基（整块铺满，y=0 与外部地面齐平）---
fill -6 0 -6 6 0 5 minecraft:smooth_stone

# --- 3. 四面墙（y=1..5，墙脚踩在地基上）---
fill -6 1 -6 6 5 -6 minecraft:light_gray_concrete
fill -6 1 5 6 5 5 minecraft:light_gray_concrete
fill -6 1 -5 -6 5 4 minecraft:light_gray_concrete
fill 6 1 -5 6 5 4 minecraft:light_gray_concrete

# --- 4. 屋顶 ---
fill -6 6 -6 6 6 5 minecraft:light_gray_concrete

# --- 5. 北面门洞：宽 2 高 3，开在墙面上 (z=-6)，与地板同高 ---
fill -1 1 -6 0 3 -6 minecraft:air

# --- 6. 双开门（dark_oak，两扇，各 2 格高）---
setblock -1 1 -6 minecraft:dark_oak_door[facing=north,half=lower,hinge=left,open=false,powered=false]
setblock -1 2 -6 minecraft:dark_oak_door[facing=north,half=upper,hinge=left,open=false,powered=false]
setblock 0 1 -6 minecraft:dark_oak_door[facing=north,half=lower,hinge=right,open=false,powered=false]
setblock 0 2 -6 minecraft:dark_oak_door[facing=north,half=upper,hinge=right,open=false,powered=false]

# --- 7. 东西两侧窗（2×2 玻璃）---
fill 6 2 -3 6 3 2 minecraft:glass
fill -6 2 -3 -6 3 2 minecraft:glass

# --- 8. 天花板灯 ---
setblock -3 5 -2 minecraft:sea_lantern
setblock 0 5 -2 minecraft:sea_lantern
setblock 3 5 -2 minecraft:sea_lantern

# --- 9. 东侧：3 个武器展示柜（贴东墙，正面朝西对着屋里）---
setblock 5 1 -3 tacz:gun_display_case[facing=west]
setblock 5 1 -1 tacz:gun_display_case[facing=west]
setblock 5 1 1 tacz:gun_display_case[facing=west]

# 展示柜里的 5 把枪（槽位 0..3 是柜内 4×4 网格的第一排）
data merge block 5 1 -3 {Items:[{Slot:0b,Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}}}},{Slot:1b,Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:m9a4",GunCurrentAmmoCount:17,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}}}}}]}
data merge block 5 1 -1 {Items:[{Slot:0b,Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}}}}}]}
data merge block 5 1 1 {Items:[{Slot:0b,Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b,AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}}}}},{Slot:1b,Item:{id:"tacz:modern_kinetic_gun",Count:1b,tag:{GunId:"tacz:m870",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b}}}]}

# --- 10. 西侧：挂板墙（3 块，留给玩家自己挂枪；正面朝东）---
setblock -5 1 -3 tacz:gun_pegboard[facing=east]
setblock -5 1 0 tacz:gun_pegboard[facing=east]
setblock -5 1 3 tacz:gun_pegboard[facing=east]

# --- 11. 弹药库 ---
setblock 5 1 3 tacz:ammo_storage
setblock 5 1 4 tacz:ammo_storage_gold

# --- 12. 枪械工作台（床式双块：foot 在南、head 在北）---
# 用法：右键 → 左边选配方 → 点制造。材料从背包直接扣，不够时**点了没有任何反应**（不报错）；
# 成品掉在脚下地上，记得低头捡；创造模式跳过扣材料。材料不够时先跑
# /function gosh:debug/give_materials（再不行按 docs/commands.md §9 排查）
setblock -3 1 3 tacz:gun_smith_table[facing=north,part=foot]{BlockId:"tacz:gun_smith_table"}
setblock -3 1 2 tacz:gun_smith_table[facing=north,part=head]{BlockId:"tacz:gun_smith_table"}

# --- 13. 训练靶（门口两侧，打墙不掉块的验证就用它们）---
setblock 2 1 -4 tacz:target
setblock -2 1 -4 tacz:target

# --- 14. 补给箱：5 把枪 + 配套弹药 + 配件 ---
setblock 3 1 3 minecraft:chest
# 枪（满弹匣、已插配件，栓动/半自动/全自动按各自枪型写）
item replace block 3 1 3 container.0 with tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_mk5hd"}}}
item replace block 3 1 3 container.1 with tacz:modern_kinetic_gun{GunId:"tacz:m9a4",GunCurrentAmmoCount:17,GunFireMode:"SEMI",HasBulletInBarrel:1b,AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_wraith"}}}
item replace block 3 1 3 container.2 with tacz:modern_kinetic_gun{GunId:"tacz:hk_mp5a5",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b,AttachmentMUZZLE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:muzzle_silencer_ursus"}}}
item replace block 3 1 3 container.3 with tacz:modern_kinetic_gun{GunId:"tacz:m870",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b}
item replace block 3 1 3 container.4 with tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b,AttachmentSCOPE:{id:"tacz:attachment",Count:1b,tag:{AttachmentId:"tacz:scope_acog_ta31"}}}
# 对应弹药：30-06 / 9mm / 12g / 7.62x39（AmmoId 必须带 tacz: 命名空间，见 bugs.md B-006）
# 数量必须 ≤ 各自 stack_size：30_06=36、9mm=60、12g=36、762x39=60。
# 超了不是「少给几发」，而是整条命令报错、整个函数加载失败（bugs.md B-014）。
item replace block 3 1 3 container.5 with tacz:ammo{AmmoId:"tacz:30_06"} 36
item replace block 3 1 3 container.6 with tacz:ammo{AmmoId:"tacz:9mm"} 60
item replace block 3 1 3 container.7 with tacz:ammo{AmmoId:"tacz:12g"} 36
item replace block 3 1 3 container.8 with tacz:ammo{AmmoId:"tacz:762x39"} 60
# 备用配件（拆下来能自己换：AttachmentId 是配件物品的 NBT）
item replace block 3 1 3 container.9 with tacz:attachment{AttachmentId:"tacz:scope_mk5hd"}
item replace block 3 1 3 container.10 with tacz:attachment{AttachmentId:"tacz:muzzle_silencer_phantom_s1"}
item replace block 3 1 3 container.11 with tacz:attachment{AttachmentId:"tacz:muzzle_silencer_ursus"}
item replace block 3 1 3 container.13 with tacz:attachment{AttachmentId:"tacz:muzzle_silencer_wraith"}
item replace block 3 1 3 container.12 with tacz:attachment{AttachmentId:"tacz:scope_acog_ta31"}

# --- 15. 告示牌（补给箱旁，1.20.1 用 front_text）---
setblock 2 1 3 minecraft:oak_sign[rotation=4]
data merge block 2 1 3 {front_text:{messages:['{"text":"补给箱：5 把枪 + 弹药","color":"black"}','{"text":"枪：狙 / 手枪 / SMG / 霰弹 / 步枪","color":"dark_gray"}','{"text":"一键全拿：/function gosh:chapter1/give_kit","color":"dark_green"}','{"text":"打墙不掉块（TaCZ common 已关）","color":"dark_gray"}']}}
setblock 4 1 3 minecraft:oak_sign[rotation=12]
data merge block 4 1 3 {front_text:{messages:['{"text":"武器展示区","color":"black"}','{"text":"东墙：3 个武器展示柜","color":"dark_gray"}','{"text":"西墙：3 块挂板（潜行+空手解锁）","color":"dark_gray"}','{"text":"潜行右键可锁定 / 解锁","color":"dark_gray"}']}}

# --- 16. 门口外的一片空地（防止门被土坡堵住）---
fill -2 0 -8 1 0 -7 minecraft:smooth_stone
fill -1 1 -7 0 3 -7 minecraft:air

# --- 17. 提示 ---
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"安全屋已重建（1.3 完成态）","color":"green"},{"text":" —— 门朝北（-Z）；屋里是安全区；补给箱在东侧角落","color":"white"}]
