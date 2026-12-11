# gosh:chapter1/spawn_raider_sentry —— 生成一名放哨兵（手枪，26 格索敌，20 血）
summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_sentry",PersistenceRequired:1b,CustomName:'{"text":"放哨兵","color":"yellow"}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.new"]}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set 26
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
