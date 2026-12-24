# 只在固定配给时扣超额，保留剩余物品所在的槽位。分组处理避免大量递归。
execute if score #delta gosh.cp.tmp matches ..-64 run clear @s gosh:medkit_field 64
execute if score #delta gosh.cp.tmp matches ..-64 run scoreboard players add #delta gosh.cp.tmp 64
execute if score #delta gosh.cp.tmp matches ..-32 run clear @s gosh:medkit_field 32
execute if score #delta gosh.cp.tmp matches ..-32 run scoreboard players add #delta gosh.cp.tmp 32
execute if score #delta gosh.cp.tmp matches ..-16 run clear @s gosh:medkit_field 16
execute if score #delta gosh.cp.tmp matches ..-16 run scoreboard players add #delta gosh.cp.tmp 16
execute if score #delta gosh.cp.tmp matches ..-8 run clear @s gosh:medkit_field 8
execute if score #delta gosh.cp.tmp matches ..-8 run scoreboard players add #delta gosh.cp.tmp 8
execute if score #delta gosh.cp.tmp matches ..-4 run clear @s gosh:medkit_field 4
execute if score #delta gosh.cp.tmp matches ..-4 run scoreboard players add #delta gosh.cp.tmp 4
execute if score #delta gosh.cp.tmp matches ..-2 run clear @s gosh:medkit_field 2
execute if score #delta gosh.cp.tmp matches ..-2 run scoreboard players add #delta gosh.cp.tmp 2
execute if score #delta gosh.cp.tmp matches ..-1 run clear @s gosh:medkit_field 1
execute if score #delta gosh.cp.tmp matches ..-1 run scoreboard players add #delta gosh.cp.tmp 1
execute if score #delta gosh.cp.tmp matches ..-1 run function gosh_checkpoint:internal/kit/trim
