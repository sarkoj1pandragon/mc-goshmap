# gosh:debug/goto_20 — 关卡1 已完成：已取得门禁卡，准备乘车
scoreboard players set @a gosh.stage 20
scoreboard players set @a gosh.alarm 0
scoreboard players set @a gosh.hurt_tick 0
# TODO Phase 3: 注册 gosh:keycard_warehouse 后再取消注释
# give @a gosh:keycard_warehouse
tp @a 0.5 1 -400.5 180 0
tellraw @a {"text":"[gosh] -> stage 20 已持门禁卡","color":"gold"}
