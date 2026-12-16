# 每次使用执行玩家的实际维度与脚下坐标。归属坐标是整数方块边界。
data modify storage gosh_enemy:work req set value {}
data modify storage gosh_enemy:work out set value {ok:0b,reason:"no_player"}
execute unless entity @s[type=minecraft:player] run return 0
data modify storage gosh_enemy:work out set value {ok:0b,reason:"no_zone"}
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
scoreboard players set #hits gosh.en.tmp 0
scoreboard players set #edge gosh.en.tmp 0
execute store result score #p0 gosh.en.tmp run data get entity @s Pos[0]
execute store result score #p1 gosh.en.tmp run data get entity @s Pos[1]
execute store result score #p2 gosh.en.tmp run data get entity @s Pos[2]
execute if data storage gosh_enemy:state scenes.test_a.zones.main.bounds[0] run function gosh_enemy:internal/spatial/test_a_main
execute if data storage gosh_enemy:state scenes.test_a.zones.upper.bounds[0] run function gosh_enemy:internal/spatial/test_a_upper
execute if data storage gosh_enemy:state scenes.test_a.zones.lower.bounds[0] run function gosh_enemy:internal/spatial/test_a_lower
execute if data storage gosh_enemy:state scenes.test_b.zones.main.bounds[0] run function gosh_enemy:internal/spatial/test_b_main
execute if data storage gosh_enemy:state scenes.test_b.zones.upper.bounds[0] run function gosh_enemy:internal/spatial/test_b_upper
execute if data storage gosh_enemy:state scenes.test_b.zones.lower.bounds[0] run function gosh_enemy:internal/spatial/test_b_lower
execute if data storage gosh_enemy:state scenes.s1.zones."1a".bounds[0] run function gosh_enemy:internal/spatial/s1_1a
execute if data storage gosh_enemy:state scenes.s1.zones."1b".bounds[0] run function gosh_enemy:internal/spatial/s1_1b
execute if score #hits gosh.en.tmp matches 2.. run data modify storage gosh_enemy:work out set value {ok:0b,reason:"ambiguous_zone"}
execute if score #hits gosh.en.tmp matches 1 run data modify storage gosh_enemy:work out set value {ok:1b}
