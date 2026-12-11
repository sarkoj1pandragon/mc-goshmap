# gosh:chapter1/spawn_raider_lt —— 货仓小头目（AK + 铁盔，32 格索敌，30 血）
summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_lt",PersistenceRequired:1b,CustomName:'{"text":"货仓小头目","color":"light_purple"}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.new"]}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set 32
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.max_health base set 30
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {Health:30.0f}
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
