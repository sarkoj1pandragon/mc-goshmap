# 黑暗只缩短主仓第一眼发现距离，反击、枪声和当前交火不受影响。
scoreboard players set #threeQ gosh.en.tmp 3
scoreboard players set #fourQ gosh.en.tmp 4
scoreboard players operation #radius gosh.en.tmp *= #threeQ gosh.en.tmp
scoreboard players operation #radius gosh.en.tmp /= #fourQ gosh.en.tmp
execute if score #radius gosh.en.tmp matches 0 run scoreboard players set #radius gosh.en.tmp 1
