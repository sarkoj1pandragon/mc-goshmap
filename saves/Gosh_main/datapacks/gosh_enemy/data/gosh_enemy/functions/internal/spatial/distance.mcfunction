# 定点数 1/32 格，半径限制在 512 内。先截断远距离，避免平方溢出。
scoreboard players set #inside gosh.en.tmp 0
scoreboard players set #sum gosh.en.tmp 0
scoreboard players operation #radius gosh.en.tmp *= #scale gosh.en.tmp
scoreboard players set #negative gosh.en.tmp 0
scoreboard players operation #negative gosh.en.tmp -= #radius gosh.en.tmp
execute store result score #part gosh.en.tmp run data get entity @s Pos[0] 32
execute store result score #base gosh.en.tmp run data get storage gosh_enemy:work center[0] 32
scoreboard players operation #part gosh.en.tmp -= #base gosh.en.tmp
execute if score #part gosh.en.tmp > #radius gosh.en.tmp run return 0
execute if score #part gosh.en.tmp < #negative gosh.en.tmp run return 0
scoreboard players operation #part gosh.en.tmp *= #part gosh.en.tmp
scoreboard players operation #sum gosh.en.tmp += #part gosh.en.tmp
execute store result score #part gosh.en.tmp run data get entity @s Pos[1] 32
execute store result score #base gosh.en.tmp run data get storage gosh_enemy:work center[1] 32
scoreboard players operation #part gosh.en.tmp -= #base gosh.en.tmp
execute if score #part gosh.en.tmp > #radius gosh.en.tmp run return 0
execute if score #part gosh.en.tmp < #negative gosh.en.tmp run return 0
scoreboard players operation #part gosh.en.tmp *= #part gosh.en.tmp
scoreboard players operation #sum gosh.en.tmp += #part gosh.en.tmp
execute store result score #part gosh.en.tmp run data get entity @s Pos[2] 32
execute store result score #base gosh.en.tmp run data get storage gosh_enemy:work center[2] 32
scoreboard players operation #part gosh.en.tmp -= #base gosh.en.tmp
execute if score #part gosh.en.tmp > #radius gosh.en.tmp run return 0
execute if score #part gosh.en.tmp < #negative gosh.en.tmp run return 0
scoreboard players operation #part gosh.en.tmp *= #part gosh.en.tmp
scoreboard players operation #sum gosh.en.tmp += #part gosh.en.tmp
scoreboard players operation #radius gosh.en.tmp *= #radius gosh.en.tmp
execute if score #sum gosh.en.tmp <= #radius gosh.en.tmp run scoreboard players set #inside gosh.en.tmp 1
