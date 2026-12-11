# ============================================================
# gosh:chapter1/safehouse_kit —— 安全屋骨架（MVP 简化版）
# 位置：以 (0,0,0) 为原点，内空 11(x) × 5(y) × 10(z)，出口朝北 (z-)
# 调用场景：/function gosh:debug/build_safehouse
# 注意：会覆盖 (0,0,0) 周围 13×7×12 的方块，别在已有的重要建筑上调用
# ============================================================

# --- 1. 清空 / 外壳 ---
fill -6 0 -6 6 6 5 minecraft:air
fill -6 0 -6 6 6 5 minecraft:light_gray_concrete

# --- 2. 掏空内部 ---
fill -5 1 -5 5 5 4 minecraft:air

# --- 3. 地板 ---
fill -5 0 -5 5 0 4 minecraft:smooth_stone

# --- 4. 北面门洞（宽 2 高 3）---
fill -1 1 -5 0 3 -5 minecraft:air

# --- 5. 东西两侧窗（2×2 玻璃）---
fill 6 2 -3 6 3 2 minecraft:glass
fill -6 2 -3 -6 3 2 minecraft:glass

# --- 6. 天花板灯 ---
setblock -3 5 -2 minecraft:sea_lantern
setblock 0 5 -2 minecraft:sea_lantern
setblock 3 5 -2 minecraft:sea_lantern

# --- 7. 柜台：东侧武器展示柜 ---
setblock 5 1 -3 tacz:gun_display_case
setblock 5 1 -1 tacz:gun_display_case
setblock 5 1 1 tacz:gun_display_case

# --- 8. 西侧枪架墙（TaCZ 挂钩板）---
setblock -5 2 -3 tacz:gun_pegboard
setblock -5 2 0 tacz:gun_pegboard
setblock -5 2 3 tacz:gun_pegboard

# --- 9. 弹药库 ---
setblock 5 1 3 tacz:ammo_storage
setblock 5 1 4 tacz:ammo_storage_gold

# --- 10. 工作台（枪械改装）---
setblock -3 1 3 tacz:gun_smith_table

# --- 11. 训练靶 ---
setblock 2 1 -4 tacz:target
setblock -2 1 -4 tacz:target

# --- 12. 补给箱：三把枪 + 弹药 ---
setblock 3 1 3 minecraft:chest
item replace block 3 1 3 container.0 with tacz:modern_kinetic_gun{GunId:"tacz:ak47",GunCurrentAmmoCount:30,GunFireMode:"AUTO",HasBulletInBarrel:1b}
item replace block 3 1 3 container.1 with tacz:modern_kinetic_gun{GunId:"tacz:m700",GunCurrentAmmoCount:5,GunFireMode:"SEMI",HasBulletInBarrel:1b}
item replace block 3 1 3 container.2 with tacz:modern_kinetic_gun{GunId:"tacz:m9a4",GunCurrentAmmoCount:15,HasBulletInBarrel:1b}
item replace block 3 1 3 container.3 with tacz:ammo{AmmoId:"762x39"} 60
item replace block 3 1 3 container.4 with tacz:ammo{AmmoId:"308"} 30
item replace block 3 1 3 container.5 with tacz:ammo{AmmoId:"9mm"} 60

# --- 13. 提示 ---
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"安全屋骨架已生成","color":"green"},{"text":" —— 进门左侧枪架、右侧弹药库，柜台展示柜可放枪","color":"white"}]
