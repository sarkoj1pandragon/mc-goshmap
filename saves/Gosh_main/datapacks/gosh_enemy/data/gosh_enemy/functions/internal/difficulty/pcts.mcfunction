# 将当前难度层级对应、已校验有效的全局倍率换算为整数百分比，供生成时缩放。
# 直接存整数会让 0.85 向下取整成 84，因此先乘 1000 并加 5，再除以 10。
scoreboard players set #ten gosh.en.tmp 10
scoreboard players set #difficultyHp gosh.en.tmp 1000
scoreboard players set #difficultySpeed gosh.en.tmp 1000
execute if data storage gosh_enemy:runtime difficulty{tier:1} if data storage gosh_enemy:config active.global.difficulty_easy_hp store result score #difficultyHp gosh.en.tmp run data get storage gosh_enemy:config active.global.difficulty_easy_hp 1000
execute if data storage gosh_enemy:runtime difficulty{tier:1} if data storage gosh_enemy:config active.global.difficulty_easy_speed store result score #difficultySpeed gosh.en.tmp run data get storage gosh_enemy:config active.global.difficulty_easy_speed 1000
execute if data storage gosh_enemy:runtime difficulty{tier:2} if data storage gosh_enemy:config active.global.difficulty_normal_hp store result score #difficultyHp gosh.en.tmp run data get storage gosh_enemy:config active.global.difficulty_normal_hp 1000
execute if data storage gosh_enemy:runtime difficulty{tier:2} if data storage gosh_enemy:config active.global.difficulty_normal_speed store result score #difficultySpeed gosh.en.tmp run data get storage gosh_enemy:config active.global.difficulty_normal_speed 1000
execute if data storage gosh_enemy:runtime difficulty{tier:3} if data storage gosh_enemy:config active.global.difficulty_hard_hp store result score #difficultyHp gosh.en.tmp run data get storage gosh_enemy:config active.global.difficulty_hard_hp 1000
execute if data storage gosh_enemy:runtime difficulty{tier:3} if data storage gosh_enemy:config active.global.difficulty_hard_speed store result score #difficultySpeed gosh.en.tmp run data get storage gosh_enemy:config active.global.difficulty_hard_speed 1000
scoreboard players add #difficultyHp gosh.en.tmp 5
scoreboard players add #difficultySpeed gosh.en.tmp 5
scoreboard players operation #difficultyHp gosh.en.tmp /= #ten gosh.en.tmp
scoreboard players operation #difficultySpeed gosh.en.tmp /= #ten gosh.en.tmp
execute store result storage gosh_enemy:runtime difficulty.hp_pct int 1 run scoreboard players get #difficultyHp gosh.en.tmp
execute store result storage gosh_enemy:runtime difficulty.speed_pct int 1 run scoreboard players get #difficultySpeed gosh.en.tmp
