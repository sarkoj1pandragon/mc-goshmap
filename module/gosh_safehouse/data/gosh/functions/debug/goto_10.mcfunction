# gosh:debug/goto_10 — 关卡1：加油站 / 广告牌狙击点
scoreboard players set @a gosh.stage 10
scoreboard players set @a gosh.alarm 0
scoreboard players set @a gosh.hurt_tick 0
tp @a 0.5 1 -400.5 180 0
tellraw @a {"text":"[gosh] -> stage 10 关卡1 加油站","color":"gold"}
