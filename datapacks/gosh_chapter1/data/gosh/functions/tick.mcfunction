# gosh:tick — 每 tick 调用。保持轻量，只放调度与计时。

# ============================================================
# 1) 安全屋安全区（P1.2）
#    区域：x -6..6, y 0..7, z -6..6（包含门口）
#    效果：屋内玩家免伤（Resistance 255 = 完全不掉血）+ 快速回血
#    怪物：只清除「有生命值的非玩家实体」（铁傀儡/僵尸/敌方 NPC…），
#          **子弹、掉落物、展示框、盔甲架全部放行**，否则屋内开枪打不中东西
# ============================================================
execute as @a[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] run effect give @s minecraft:resistance 2 254 true
execute as @a[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] run effect give @s minecraft:regeneration 2 4 true
execute as @e[x=-6,y=0,z=-6,dx=13,dy=7,dz=13] if data entity @s Health unless entity @s[type=minecraft:player] unless entity @s[type=minecraft:armor_stand] run kill @s

# Phase 2 在此接入：
#   TODO 脱战回血：6 秒未受伤且 <50% -> 缓慢回至 50%
#   TODO 近距暴露：敌人锁定玩家 2 秒未清除 -> alarm=1
#   TODO C4 倒计时 / 车辆切关倒计时
