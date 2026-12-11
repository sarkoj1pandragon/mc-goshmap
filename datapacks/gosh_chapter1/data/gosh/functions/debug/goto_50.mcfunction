# gosh:debug/goto_50 — 关卡3：公路撤离点 / 结算
scoreboard players set @a gosh.stage 50
scoreboard players set @a gosh.alarm 0
scoreboard players set @a gosh.hurt_tick 0
tp @a 400.5 1 70.5 180 0
tellraw @a {"text":"[gosh] -> stage 50 撤离待命","color":"gold"}
