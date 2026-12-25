# 黑暗只缩短主仓第一眼发现距离，反击、枪声和当前交火不受影响。
scoreboard players set #lightNum gosh.en.tmp 3
scoreboard players set #lightDen gosh.en.tmp 4
# 26 号从墙内到 C4 中心约 6.42 格。断电时仅该点保留 7/8 视距，仍需通过窄缝目视。
execute if entity @s[tag=gosh.en.ambush] run scoreboard players set #lightNum gosh.en.tmp 7
execute if entity @s[tag=gosh.en.ambush] run scoreboard players set #lightDen gosh.en.tmp 8
scoreboard players operation #radius gosh.en.tmp *= #lightNum gosh.en.tmp
scoreboard players operation #radius gosh.en.tmp /= #lightDen gosh.en.tmp
execute if score #radius gosh.en.tmp matches 0 run scoreboard players set #radius gosh.en.tmp 1
