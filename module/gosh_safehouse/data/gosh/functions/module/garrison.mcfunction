# gosh:module/garrison —— 在安全屋里摆 4 名守军（测试/演示用）
# 需要先 /function gosh:module/install（或 place）建好安全屋。
# 注意：gosh:tick 的安全区会清「有生命值」的活体，守军必须打 tag=gosh.guard 才不会被秒杀。
execute unless entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tellraw @s [{"text":"[gosh] 还没有安全屋锚点，先跑 /function gosh:module/install","color":"yellow"}]
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~-2 ~1 ~-2 run function gosh_enemy_sentry:spawn
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~2 ~1 ~-2 run function gosh_enemy_heavy:spawn
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~-2 ~1 ~2 run function gosh_enemy_sentry:spawn
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~2 ~1 ~2 run function gosh_enemy_lt:spawn
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] positioned ~ ~ ~ run tag @e[type=tacznpcs:npc,tag=gosh.hostile,distance=..6] add gosh.guard
execute if entity @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"安全屋已布置 4 名守军（清场用 clear_scene / 重置用 debug/clear）","color":"green"}]
