execute unless block ~ ~-1 ~ #gosh_enemy:patrol_floor run return 0
execute if block ~ ~-1 ~ minecraft:iron_trapdoor[open=true] run return 0
# 出入配电房只放行已打开的云杉门，保留其他路线的原通行检查。
execute if entity @s[tag=gosh.en.sparky] if block ~ ~ ~ minecraft:spruce_door[half=lower,open=true] if block ~ ~1 ~ minecraft:spruce_door[half=upper,open=true] run tp @s ~ ~ ~ ~ 0
execute unless block ~ ~ ~ #gosh_enemy:patrol_clear run return 0
execute unless block ~ ~1 ~ #gosh_enemy:patrol_clear run return 0
# 高廊和箱顶边走边朝仓内俯看。位移仍由 step 按路点计算，接敌后交给原生瞄准。
execute if score @s gosh.en.route matches 24 if score #leg gosh.en.tmp matches 1 run tp @s ~ ~ ~ -130 25
execute if score @s gosh.en.route matches 24 if score #leg gosh.en.tmp matches 2 run tp @s ~ ~ ~ -50 25
execute if score @s gosh.en.route matches 36 if score #leg gosh.en.tmp matches 1..2 run tp @s ~ ~ ~ -35 25
execute if score @s gosh.en.route matches 36 if score #leg gosh.en.tmp matches 3..7 run tp @s ~ ~ ~ 145 25
execute if score @s gosh.en.route matches 46 if score #leg gosh.en.tmp matches 1..3 run tp @s ~ ~ ~ -35 16
execute if score @s gosh.en.route matches 46 if score #leg gosh.en.tmp matches 4..6 run tp @s ~ ~ ~ 145 16
execute unless score @s gosh.en.route matches 24 unless score @s gosh.en.route matches 36 unless score @s gosh.en.route matches 46 run tp @s ~ ~ ~ ~ 0
