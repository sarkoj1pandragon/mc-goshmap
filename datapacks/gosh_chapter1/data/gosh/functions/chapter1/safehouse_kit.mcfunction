# ============================================================
# gosh:chapter1/safehouse_kit —— 安全屋骨架（P1.2 修正版）
# 位置：以 (0,0,0) 为中心，内空 11(x) × 5(y) × 10(z)，门朝北 (z-)
# 地面：地板与外部地面同高（都在 y=0），从门口平走进来，不用跳台阶
# 调用：/function gosh:debug/build_safehouse
# 注意：会清空 (0,0,0) 周围 13×7×12 的方块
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

# --- 6. 东西两侧窗（2×2 玻璃）---
fill 6 2 -3 6 3 2 minecraft:glass
fill -6 2 -3 -6 3 2 minecraft:glass

# --- 7. 天花板灯 ---
setblock -3 5 -2 minecraft:sea_lantern
setblock 0 5 -2 minecraft:sea_lantern
setblock 3 5 -2 minecraft:sea_lantern

# --- 8. 柜台：东侧武器展示柜 ---
setblock 5 1 -3 tacz:gun_display_case
setblock 5 1 -1 tacz:gun_display_case
setblock 5 1 1 tacz:gun_display_case

# --- 9. 西侧枪架墙（TaCZ 挂钩板）---
setblock -5 2 -3 tacz:gun_pegboard
setblock -5 2 0 tacz:gun_pegboard
setblock -5 2 3 tacz:gun_pegboard

# --- 10. 弹药库 ---
setblock 5 1 3 tacz:ammo_storage
setblock 5 1 4 tacz:ammo_storage_gold

# --- 11. 工作台（枪械改装，床式双块：foot 在南、head 在北）---
setblock -3 1 3 tacz:gun_smith_table[facing=north,part=foot]{BlockId:"tacz:gun_smith_table"} replace
setblock -3 1 2 tacz:gun_smith_table[facing=north,part=head]{BlockId:"tacz:gun_smith_table"} replace

# --- 12. 训练靶 ---
setblock 2 1 -4 tacz:target
setblock -2 1 -4 tacz:target

# --- 13. 补给箱：三把枪 + 弹药 ---
setblock 3 1 3 minecraft:chest
item replace block 3 1 3 container.0 with tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b}
item replace block 3 1 3 container.1 with tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b}
item replace block 3 1 3 container.2 with tacz:modern_kinetic_gun{GunId:"tacz:m9a4",GunCurrentAmmoCount:15,HasBulletInBarrel:1b}
item replace block 3 1 3 container.3 with tacz:ammo{AmmoId:"tacz:762x39"} 60
item replace block 3 1 3 container.4 with tacz:ammo{AmmoId:"tacz:308"} 30
item replace block 3 1 3 container.5 with tacz:ammo{AmmoId:"tacz:9mm"} 60

# --- 14. 门口外的一片空地（防止门被土坡堵住）---
fill -2 0 -8 1 0 -7 minecraft:smooth_stone
fill -1 1 -7 0 3 -7 minecraft:air

# --- 15. 提示 ---
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"安全屋已重建","color":"green"},{"text":" —— 大门朝北（-Z），与地面齐平直接走进来；屋里为安全区，怪物会被自动清除","color":"white"}]
