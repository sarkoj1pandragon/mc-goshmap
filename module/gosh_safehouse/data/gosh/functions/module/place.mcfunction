# ============================================================
# gosh:module/place —— 把「安全屋 + 警报」模块拼到玩家脚下（任何世界、任何坐标）
#
# 用法：站在你想放房子的地方，/function gosh:module/place
#   - 会在你脚下打一个隐形锚点（minecraft:marker, tag=gosh.anchor）
#   - 房子/枪柜/改装台/弹药库/靶子/箱子里的一切都按「锚点 + 局部坐标」生成
#   - 生成后把你放到北门外，面朝大门
#   - 同时把世界出生点设到锚点（做场景时可事后自行 /setworldspawn）
#
# 依赖：锚点相对坐标。搬动/重放时先跑 place（会自动清掉旧锚点），
#       不要手动移动 marker，否则警报灯/增援位置会对不上。
# ============================================================

# 1. 清旧锚点（重复放置不会留下两个）
kill @e[type=minecraft:marker,tag=gosh.anchor]

# 2. 在玩家脚下一格打新锚点（锚点 = 模块局部原点 = 地板所在层）
summon minecraft:marker ~ ~-1 ~ {Tags:["gosh.anchor"]}

# 3. 按锚点生成房子本体（safehouse_kit 里全部是 ~ 相对坐标）
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run function gosh:chapter1/safehouse_kit
function gosh:chapter1/repair_workbenches

# 4. 设出生点 + 把放置者送到门外（门在局部 z=-6，门外站在 z=-9，y=地板+1）
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run setworldspawn ~ ~1 ~-9
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tp @s ~0.5 ~1 ~-9 0 0

# 5. 提示
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"安全屋模块已拼到当前位置（锚点已登记）","color":"green"}]
tellraw @s [{"text":"[gosh] ","color":"gray"},{"text":"下一步：/function gosh:chapter1/give_kit 领枪；敌人用 gosh_enemy_core 模块","color":"yellow"}]
