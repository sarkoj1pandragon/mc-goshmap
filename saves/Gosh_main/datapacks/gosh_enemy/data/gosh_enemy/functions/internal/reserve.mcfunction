scoreboard players set #used gosh.en.tmp 0
execute if data storage gosh_enemy:work required[0].spawned_round run execute store result score #used gosh.en.tmp run data get storage gosh_enemy:work required[0].spawned_round
execute unless score #used gosh.en.tmp = #round gosh.en.tmp run scoreboard players add #reserve gosh.en.tmp 1
data remove storage gosh_enemy:work required[0]
execute if data storage gosh_enemy:work required[0] run function gosh_enemy:internal/reserve
