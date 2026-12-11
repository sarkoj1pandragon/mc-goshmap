# gosh:debug/repair_table —— 在第1章安全屋原位修复枪械工作台
# 问题背景：tacz:gun_smith_table 是「床式」双块结构（part=foot + part=head），
# 只放单块会在方块更新时被判定为孤立方块而消失，所以需要成对放置。
# 用法：进世界后（确认在正史存档）执行
#   /function gosh:debug/repair_table
# 执行后请右键「靠南那一格」(z=3) 打开工作台界面。

execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-3 ~1 ~3 tacz:gun_smith_table[facing=north,part=foot]{BlockId:"tacz:gun_smith_table"} replace
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setblock ~-3 ~1 ~2 tacz:gun_smith_table[facing=north,part=head]{BlockId:"tacz:gun_smith_table"} replace
