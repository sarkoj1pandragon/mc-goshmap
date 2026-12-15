execute store result score #nc gosh.en.tmp run data get storage gosh_enemy:work limits.cap_normal
execute store result score #ac gosh.en.tmp run data get storage gosh_enemy:work limits.cap_alarm
scoreboard players operation #free gosh.en.tmp = #ac gosh.en.tmp
scoreboard players operation #free gosh.en.tmp -= #total gosh.en.tmp
scoreboard players operation #free gosh.en.tmp -= #reserve gosh.en.tmp
scoreboard players operation #slots gosh.en.tmp = #nc gosh.en.tmp
scoreboard players operation #slots gosh.en.tmp -= #normal gosh.en.tmp
scoreboard players operation #slots gosh.en.tmp -= #reserve gosh.en.tmp
scoreboard players set #conflict gosh.en.tmp 0
execute if score #nc gosh.en.tmp > #ac gosh.en.tmp run scoreboard players set #conflict gosh.en.tmp 1
execute if score #must gosh.en.tmp > #nc gosh.en.tmp run scoreboard players set #conflict gosh.en.tmp 1
execute if score #slots gosh.en.tmp matches ..-1 run scoreboard players set #conflict gosh.en.tmp 1
execute if score #free gosh.en.tmp matches ..-1 run scoreboard players set #conflict gosh.en.tmp 1
