# gosh:chapter1/_alarm_start —— 警报真正生效体（只由 alarm_on 调用）
# 1.5 验收：无消音打一枪 → 1 秒内响警报 + 3 名增援从门外跑进来

scoreboard players set gosh_alarm gosh.alarm 1

# 声音 + 屏幕提示
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run playsound minecraft:event.raid.horn master @a ~ ~ ~ 1
tellraw @a [{"text":"!!","color":"red","bold":true},{"text":" 警报响了——他们听见枪声了","color":"red"}]

# 天花板灯变红（3 盏，与 safehouse 快照里的海晶灯同位）
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-3 ~5 ~-2 minecraft:redstone_lamp[lit=true]
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~ ~5 ~-2 minecraft:redstone_lamp[lit=true]
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~3 ~5 ~-2 minecraft:redstone_lamp[lit=true]

# 3 名增援，从北门外 (z=-8) 冲进来（敌兵来自 gosh_enemy_* 模块）
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~-2 ~1 ~-8 run function gosh_enemy_sentry:spawn
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~ ~1 ~-8 run function gosh_enemy_heavy:spawn
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~2 ~1 ~-8 run function gosh_enemy_sentry:spawn

# 20 秒后自动复位（再次触发要等复位；schedule 同名会覆盖，不会叠加）
schedule function gosh:chapter1/alarm_reset 20s
# 清掉遗留的 gosh.fresh 标签，避免被小队引擎误当成刚刷的新兵
tag @e[tag=gosh.fresh] remove gosh.fresh
