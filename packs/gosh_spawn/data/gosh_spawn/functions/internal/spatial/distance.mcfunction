# 定点数 1/32 格，半径限制在 512 内。先截断远距离，避免平方溢出。
scoreboard players set #inside gosh.sp.tmp 0
scoreboard players set #sum gosh.sp.tmp 0
scoreboard players operation #radius gosh.sp.tmp *= #scale gosh.sp.tmp
scoreboard players set #negative gosh.sp.tmp 0
scoreboard players operation #negative gosh.sp.tmp -= #radius gosh.sp.tmp
execute store result score #part gosh.sp.tmp run data get entity @s Pos[0] 32
execute store result score #base gosh.sp.tmp run data get storage gosh_spawn:work center[0] 32
scoreboard players operation #part gosh.sp.tmp -= #base gosh.sp.tmp
execute if score #part gosh.sp.tmp > #radius gosh.sp.tmp run return 0
execute if score #part gosh.sp.tmp < #negative gosh.sp.tmp run return 0
scoreboard players operation #part gosh.sp.tmp *= #part gosh.sp.tmp
scoreboard players operation #sum gosh.sp.tmp += #part gosh.sp.tmp
execute store result score #part gosh.sp.tmp run data get entity @s Pos[1] 32
execute store result score #base gosh.sp.tmp run data get storage gosh_spawn:work center[1] 32
scoreboard players operation #part gosh.sp.tmp -= #base gosh.sp.tmp
execute if score #part gosh.sp.tmp > #radius gosh.sp.tmp run return 0
execute if score #part gosh.sp.tmp < #negative gosh.sp.tmp run return 0
scoreboard players operation #part gosh.sp.tmp *= #part gosh.sp.tmp
scoreboard players operation #sum gosh.sp.tmp += #part gosh.sp.tmp
execute store result score #part gosh.sp.tmp run data get entity @s Pos[2] 32
execute store result score #base gosh.sp.tmp run data get storage gosh_spawn:work center[2] 32
scoreboard players operation #part gosh.sp.tmp -= #base gosh.sp.tmp
execute if score #part gosh.sp.tmp > #radius gosh.sp.tmp run return 0
execute if score #part gosh.sp.tmp < #negative gosh.sp.tmp run return 0
scoreboard players operation #part gosh.sp.tmp *= #part gosh.sp.tmp
scoreboard players operation #sum gosh.sp.tmp += #part gosh.sp.tmp
scoreboard players operation #radius gosh.sp.tmp *= #radius gosh.sp.tmp
execute if score #sum gosh.sp.tmp <= #radius gosh.sp.tmp run scoreboard players set #inside gosh.sp.tmp 1
