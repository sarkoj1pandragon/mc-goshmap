# 注册时只探测该函数能否解析，避免缺少物品时影响其他包的加载。
data modify storage gosh_checkpoint:runtime items set value 1b
execute unless data storage gosh_checkpoint:runtime info{state:"active"} run return 0
execute if score #delta gosh.cp.tmp matches 1 run give @s gosh:medkit_field 1
execute if score #delta gosh.cp.tmp matches 2 run give @s gosh:medkit_field 2
execute if score #delta gosh.cp.tmp matches 3 run give @s gosh:medkit_field 3
execute if score #delta gosh.cp.tmp matches 4 run give @s gosh:medkit_field 4
execute if score #delta gosh.cp.tmp matches ..-1 run function gosh_checkpoint:internal/kit/trim
execute store result score #held gosh.cp.tmp run clear @s gosh:medkit_field 0
