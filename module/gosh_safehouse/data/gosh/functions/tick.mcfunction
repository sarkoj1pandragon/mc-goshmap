# gosh:tick — 每 tick 调用。保持轻量，只放调度与计时。

# ============================================================
# 1) 安全屋安全区（P1.2）
#    区域：x -6..6, y 0..7, z -6..6（包含门口）
#    效果：屋内玩家免伤（Resistance 255）+ 快速回血
#    清理：只清「有生命值且不是掉落物」的活体；tag=gosh.guard 的守军豁免（garrison 测试用）。
#    ⚠ B-018（2026-12-11 修）：原版 ItemEntity 也带 Health，必须排除带 Item 复合标签的实体，
#      否则掉在地上的枪械工作台产物会被每 tick 清掉（症状：屋里点「制造」没反应）。
# ============================================================
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run effect give @s minecraft:resistance 2 254 true
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run effect give @s minecraft:regeneration 2 4 true
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @e[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] if data entity @s Health unless data entity @s Item unless entity @s[type=minecraft:player] unless entity @s[type=minecraft:armor_stand] unless entity @s[tag=gosh.guard] run kill @s

# ============================================================
# 2) 进入安全屋 → 清场景怪物（阶段一 1.6 语义，2026-12-12 起替代「阵亡回档」）
#    只在「本 tick 在屋内、上一 tick 不在屋内」的边沿触发一次，避免每 tick 重复清。
#    清的是敌对 NPC（tag=gosh.hostile），掉落物/展示框/展示柜/守军都不动。
# ============================================================
execute as @a run scoreboard players set @s gosh.in_safe 0
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] as @a[x=~-6,y=~0,z=~-6,dx=13,dy=7,dz=13] run scoreboard players set @s gosh.in_safe 1
execute as @a[scores={gosh.in_safe=1}] unless score @s gosh.was_safe matches 1 run function gosh:system/clear_scene
execute as @a run scoreboard players operation @s gosh.was_safe = @s gosh.in_safe

# ============================================================
# 3) 1.5 警报：每 tick 检测「无消音开枪」
# ============================================================
function gosh:chapter1/alarm_tick

# Phase 2 在此接入：
#   TODO 脱战回血：6 秒未受伤且 <50% -> 缓慢回至 50%
#   TODO 近距暴露：敌人锁定玩家 2 秒未清除 -> alarm=1
#   TODO C4 倒计时 / 车辆切关倒计时
