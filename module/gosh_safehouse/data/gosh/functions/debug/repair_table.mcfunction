# gosh:debug/repair_table —— 在第1章安全屋原位修复全部工作台
# 问题背景：tacz:gun_smith_table 是「床式」双块结构（part=foot + part=head），
# 只放单块会在方块更新时被判定为孤立方块而消失，所以需要成对放置。
# 用法：进世界后（确认在正史存档）执行
#   /function gosh:debug/repair_table
# 执行后重新右键对应工作台。

function gosh:chapter1/repair_workbenches
