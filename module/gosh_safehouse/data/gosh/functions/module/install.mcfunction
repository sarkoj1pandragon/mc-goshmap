# ============================================================
# gosh:module/install —— 新世界一键装「安全屋关卡交接点」
# 用法：进世界后（需开作弊）/function gosh:module/install
# 顺序：清旧锚点 → 打锚点 → 造房子 → 发装备 → 提示
#
# 注意：敌人已拆成独立模块，不在这里生成。
#   要敌人：/function gosh_enemy_core:install
#           /function gosh_enemy_core:debug/place_test_spawns
# ============================================================
function gosh:module/place
function gosh:chapter1/give_kit
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"安全屋模块安装完成（关卡交接点）","color":"aqua"}]
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"敌人是独立模块：/function gosh_enemy_core:install，再用 debug/place_test_spawns 放测试生成点","color":"yellow"}]
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"交接：走到 /summon minecraft:marker ~ ~ ~ {Tags:[\"gosh.next\"]} 放的下一点，执行 /function gosh:handoff/next","color":"gray"}]
