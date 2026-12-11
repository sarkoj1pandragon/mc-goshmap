# gosh:chapter1/spawn_raider_heavy —— 重装保安（霰弹 + 铁甲，28 格索敌，20 血：爆头 2~3 发）
summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_heavy",PersistenceRequired:1b,CustomName:'{"text":"重装保安","color":"red"}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.new"]}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set 28
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.max_health base set 20
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {Health:20.0f}
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
