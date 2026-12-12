# [预备功能] 阵亡回档已从阶段一移出（2026-12-12），代码保留在 docs/06-reserve-plan.md，阶段一不验收。
# gosh:system/_reset_body —— 重置主体（只由 reset_checkpoint 在 resetting=0 时调用）
scoreboard players set gosh_state resetting 1

# 1) 警报复位
function gosh:chapter1/alarm_reset

# 2) 回满血 / 清负面状态
effect give @a minecraft:instant_health 1 100 true
effect give @a minecraft:saturation 5 5 true
effect clear @a minecraft:poison
effect clear @a minecraft:wither
effect clear @a minecraft:slowness

# 3) 清场：敌对 NPC + 掉落物（只清敌对，别把展示柜里的东西玩了）
kill @e[type=tacznpcs:npc,tag=gosh.hostile]
execute if entity @e[type=minecraft:marker,tag=gosh.checkpoint,limit=1] at @e[type=minecraft:marker,tag=gosh.checkpoint,limit=1] run kill @e[type=item,distance=..64]
execute unless entity @e[type=minecraft:marker,tag=gosh.checkpoint,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run kill @e[type=item,distance=..64]

# 4) 回到检查点（优先玩家设的 gosh.checkpoint，否则安全屋门口）
execute at @e[type=minecraft:marker,tag=gosh.checkpoint,limit=1] run tp @a ~ ~ ~
execute unless entity @e[type=minecraft:marker,tag=gosh.checkpoint,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tp @a ~0.5 ~1.0 ~0.5

# 5) 清空警报与临时标记，避免上一局的枪声残留
scoreboard players set @a gosh.fired 0
scoreboard players set @a gosh.silent 0
scoreboard players set @a gosh.ammo_prev 0

# 6) 按当前 stage 重刷该检查点敌军（目前只有 stage 0）
execute unless data storage gosh:state stage run data modify storage gosh:state stage set value 0
execute if data storage gosh:state {stage:0} run function gosh:chapter1/spawn_stage0

# 7) 2 秒后解除重入锁
schedule function gosh:system/reset_done 2s
