# [预备功能] 阵亡回档已从阶段一移出（2026-12-12），代码保留在 docs/06-reserve-plan.md，阶段一不验收。
# ============================================================
# gosh:system/reset_checkpoint —— 检查点重置（1.6）
# 调用：/function gosh:system/reset_checkpoint
#
# 防重入：gosh_state 的 resetting 分数。
#   进入时置 1，2 秒后由 gosh:system/reset_done 置回 0。
#   在置 1 期间再次调用只会提示，不会重复刷怪（本项目最易踩的坑，见 action-plan 1.6）。
# ============================================================
execute if score gosh_state resetting matches 1 run tellraw @a [{"text":"[gosh] ","color":"gray"},{"text":"正在重置中，请稍候…","color":"yellow"}]
execute if score gosh_state resetting matches 0 run function gosh:system/_reset_body
