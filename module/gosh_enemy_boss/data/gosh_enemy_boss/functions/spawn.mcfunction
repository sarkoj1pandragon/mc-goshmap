# gosh_enemy_boss:spawn —— 生成 1 名西装接头人（24 格索敌 / 30 血）
# 由小队引擎或场景脚本在「当前执行位置」调用；坐标由调用方用 ~ 给，不要写死。
summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_suit_boss",PersistenceRequired:1b,CustomName:'{"text":"西装接头人","color":"gold"}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.squad","gosh.fresh","gosh.new"]}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set 24
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.max_health base set 30
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {Health:30.0f}
item replace entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] weapon.mainhand with tacz:modern_kinetic_gun{GunId:"tacz:rhino357",GunCurrentAmmoCount:9999,GunFireMode:"SEMI",HasBulletInBarrel:1b}
# [TEMP] 掉落物临时关闭：Mob 装备/手持掉落概率清零，恢复掉落时删掉下一行
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {HandDropChances:[0f,0f],ArmorDropChances:[0f,0f,0f,0f]}
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
