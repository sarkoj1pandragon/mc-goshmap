# gosh_enemy_core:engine —— 每 1 秒执行一次（schedule 循环）
#
# 规则（见 docs/07-enemy-spawn-logic.md）：
#   - 生成点 = marker，标签 gosh.spawnpoint / gosh.ptN / gosh.team_<队伍> / gosh.ring<半径>
#   - 只有「该点位当前没有存活小队」且「有玩家进入 半径..半径+4 的环」才刷
#   - 半径 = 该队伍里索敌最远者的 follow_range + 10（保证刷出来时玩家还看不见它）

# 全局上限：逐个统计当前敌对 NPC（含增援），≥17 就这一轮不再刷（每队 4 人 → 最多到 20）
scoreboard players set gosh_count gosh.count 0
execute as @e[type=tacznpcs:npc,tag=gosh.hostile] run scoreboard players add gosh_count gosh.count 1

execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt1,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt1] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt1
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt1,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt1] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt1
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt1,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt1] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt1
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt1,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt1] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt1
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt2,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt2] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt2
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt2,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt2] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt2
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt2,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt2] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt2
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt2,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt2] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt2
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt3,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt3] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt3
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt3,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt3] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt3
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt3,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt3] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt3
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt3,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt3] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt3
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt4,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt4] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt4
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt4,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt4] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt4
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt4,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt4] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt4
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt4,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt4] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt4
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt5,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt5] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt5
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt5,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt5] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt5
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt5,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt5] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt5
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt5,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt5] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt5
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt6,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt6] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt6
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt6,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt6] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt6
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt6,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt6] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt6
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt6,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt6] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt6
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt7,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt7] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt7
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt7,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt7] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt7
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt7,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt7] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt7
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt7,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt7] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt7
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt8,tag=gosh.ring34,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt8] if entity @a[distance=34..38] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt8
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt8,tag=gosh.ring36,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt8] if entity @a[distance=36..40] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt8
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt8,tag=gosh.ring38,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt8] if entity @a[distance=38..42] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt8
execute at @e[type=minecraft:marker,tag=gosh.spawnpoint,tag=gosh.pt8,tag=gosh.ring42,limit=1] unless entity @e[type=tacznpcs:npc,tag=gosh.squad_pt8] if entity @a[distance=42..46] if score gosh_count gosh.count matches ..16 run function gosh_enemy_core:spawn_pt8

schedule function gosh_enemy_core:engine 1s replace
