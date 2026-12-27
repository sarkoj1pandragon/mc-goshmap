# 后室和柜台同在区块 (2,-1)。旧地图、落点受阻或传送失败都保留原地结算。
data modify storage gosh_chapter:state pending.step set value "onsite"
execute unless loaded 45 0 -15 run return 0
execute unless block 42 0 -15 minecraft:lectern[facing=east] run return 0
execute unless block 41 2 -15 minecraft:dark_oak_wall_sign[facing=east] run return 0
execute unless block 45 -1 -15 minecraft:dark_oak_planks run return 0
execute unless block 45 0 -15 minecraft:red_carpet run return 0
execute unless block 45 1 -15 minecraft:air run return 0
execute unless block 45 2 -15 minecraft:air run return 0
title @s times 0 8 12
title @s title {"text":"■","font":"gosh:evac","color":"black"}
execute store success score #ep_tp gosh.ch.tmp run tp @s 45.5 0.0625 -14.5 90 9
execute unless score #ep_tp gosh.ch.tmp matches 1 run return 0
execute positioned 45.5 0.0625 -14.5 unless entity @s[distance=..0.25] run return 0
data modify storage gosh_chapter:state pending.step set value "office"
