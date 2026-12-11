# ============================================================
# gosh:module/install —— 新世界一键装模块（拼图 + 守卫 + 装备）
# 用法：进世界后（需开作弊）/function gosh:module/install
# 顺序：清旧锚点 → 打锚点 → 造房子 → 放守卫 → 发装备 → 提示怎么验收
# ============================================================
function gosh:module/place
function gosh:module/garrison
function gosh:chapter1/give_kit
tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"模块安装完成。验收顺序：","color":"aqua"}]
tellraw @a [{"text":"  1) 进屋看东墙 3 个枪柜（5 把枪）、西墙挂板、2 弹药库、2 改装台、1 枪匠台、2 靶子","color":"gray"}]
tellraw @a [{"text":"  2) 对墙打 50 发 → 墙不掉块","color":"gray"}]
tellraw @a [{"text":"  3) 无消音打一枪 → 警报响 + 天花板灯变红 + 3 名增援从北门冲进来（20 秒后复位）","color":"gray"}]
tellraw @a [{"text":"  4) /function gosh:system/reset_checkpoint → 回安全屋中心、敌人重刷","color":"gray"}]
