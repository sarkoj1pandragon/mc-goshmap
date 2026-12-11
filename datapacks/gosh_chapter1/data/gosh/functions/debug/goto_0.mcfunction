# gosh:debug/goto_0 — 安全屋（基地，开场）
scoreboard players set @a gosh.stage 0
scoreboard players set @a gosh.alarm 0
scoreboard players set @a gosh.hurt_tick 0
execute at @e[type=minecraft:marker,tag=gosh.anchor,limit=1] run tp @a ~0.5 ~1 ~0.5 0 0
tellraw @a {"text":"[gosh] -> stage 0 安全屋","color":"gold"}
