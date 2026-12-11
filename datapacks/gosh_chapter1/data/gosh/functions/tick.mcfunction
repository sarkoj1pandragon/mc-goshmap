# gosh:tick — 每 tick 调用。保持轻量，只放调度与计时。

# ============================================================
# 1) 安全屋安全区（P1.2）
#    区域：x -6..6, y 0..7, z -6..6（包含门口）
#    效果：屋内玩家免伤（Resistance 255 = 完全不掉血）+ 快速回血
#    怪物：只清除「有生命值的活体」，子弹/掉落物/展示框/盔甲架/经验球全部放行。
#
#    ⚠ B-018（2026-12-11 修）：原来只排除 player / armor_stand，结果连掉落物一起清。
#      原因：原版 ItemEntity 的 NBT 里就有 Health（丢进岩浆用来烧毁的字段），
#      所以 `if data entity @s Health` 会命中掉在地上的物品 → 每 tick 全被 kill。
#      症状：在安全屋里调用枪械工作台「点制造没反应」——因为成品是以掉落物形式
#      生在玩家脚下的，生成当 tick 就被这条命令清掉了；屋外的工作台则一切正常。
#      修法：再排除带 Item 复合标签的实体（掉落物 ItemEntity、展示框 ItemFrame 都有）。
# ============================================================
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run effect give @s minecraft:resistance 2 254 true
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run effect give @s minecraft:regeneration 2 4 true
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @e[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] if data entity @s Health unless data entity @s Item unless entity @s[type=minecraft:player] unless entity @s[type=minecraft:armor_stand] run kill @s

# ============================================================
# 2) 1.5 警报：每 tick 检测「无消音开枪」
# ============================================================
function gosh:chapter1/alarm_tick

# Phase 2 在此接入：
#   TODO 脱战回血：6 秒未受伤且 <50% -> 缓慢回至 50%
#   TODO 近距暴露：敌人锁定玩家 2 秒未清除 -> alarm=1
#   TODO C4 倒计时 / 车辆切关倒计时