# gosh:debug/goto_30 — 关卡2：货仓（潜行区 / 警报实验场）
scoreboard players set @a gosh.stage 30
scoreboard players set @a gosh.alarm 0
scoreboard players set @a gosh.hurt_tick 0
tp @a 400.5 1 0.5 180 0
tellraw @a {"text":"[gosh] -> stage 30 关卡2 货仓","color":"gold"}
