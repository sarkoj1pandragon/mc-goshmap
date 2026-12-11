# gosh:debug/goto_40 — 关卡2 已完成：拿到加密账本
scoreboard players set @a gosh.stage 40
scoreboard players set @a gosh.alarm 0
scoreboard players set @a gosh.hurt_tick 0
# TODO Phase 3: 注册 gosh:intel_briefcase 后再取消注释
# give @a gosh:intel_briefcase
tp @a 400.5 1 30.5 180 0
tellraw @a {"text":"[gosh] -> stage 40 已拿账本","color":"gold"}
