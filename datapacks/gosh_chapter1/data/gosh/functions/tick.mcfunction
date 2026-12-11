# gosh:tick — 每 tick 调用。保持轻量，只放调度与计时。

# ============================================================
# 1) 安全屋安全区（P1.2）
#    区域：x -6..6, y 0..7, z -6..6（包含门口）
#    效果：屋内玩家免伤（Resistance 255 = 完全不掉血）+ 快速回血
#    怪物：任何非玩家生物在屋内都会被清除（门再窄也进不来）
# ============================================================
execute as @a[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] run effect give @s minecraft:resistance 2 254 true
execute as @a[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] run effect give @s minecraft:regeneration 2 4 true
execute as @e[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] unless entity @s[type=minecraft:player] unless entity @s[type=minecraft:item] unless entity @s[type=minecraft:experience_orb] unless entity @s[type=minecraft:arrow] unless entity @s[type=minecraft:armor_stand] unless entity @s[type=minecraft:item_frame] unless entity @s[type=minecraft:glow_item_frame] unless entity @s[type=minecraft:painting] unless entity @s[type=minecraft:boat] unless entity @s[type=minecraft:minecart] run kill @s

# Phase 2 在此接入：
#   TODO 脱战回血：6 秒未受伤且 <50% -> 缓慢回至 50%
#   TODO 近距暴露：敌人锁定玩家 2 秒未清除 -> alarm=1
#   TODO C4 倒计时 / 车辆切关倒计时
