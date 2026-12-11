# gosh:chapter1/spawn_raider_sentry —— 生成一名放哨兵（手枪，26 格索敌，9 血：普通兵爆头一枪死）
summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_sentry",PersistenceRequired:1b,CustomName:'{"text":"放哨兵","color":"yellow"}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.new"]}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set 26
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.max_health base set 9
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {Health:9.0f}
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
