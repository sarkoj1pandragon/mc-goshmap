# gosh:chapter1/spawn_raider_suit_boss —— 西装接头人（左轮，24 格索敌，30 血）
summon tacznpcs:npc ~ ~ ~ {template:"gosh_raider_suit_boss",PersistenceRequired:1b,CustomName:'{"text":"西装接头人","color":"gold"}',CustomNameVisible:1b,Tags:["gosh.hostile","gosh.new"]}
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.follow_range base set 24
attribute @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] minecraft:generic.max_health base set 30
data merge entity @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] {Health:30.0f}
tag @e[tag=gosh.new,sort=nearest,limit=1,distance=..3] remove gosh.new
