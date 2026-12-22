execute store result score #must gosh.en.tmp run data get storage gosh_enemy:work s.must
scoreboard players operation #reserve gosh.en.tmp = #must gosh.en.tmp
scoreboard players set #filled gosh.en.tmp 0
execute store result score #filled gosh.en.tmp if data storage gosh_enemy:work s.consumed[{required:1b}]
scoreboard players operation #reserve gosh.en.tmp -= #filled gosh.en.tmp
execute if score #reserve gosh.en.tmp matches ..-1 run scoreboard players set #reserve gosh.en.tmp 0
