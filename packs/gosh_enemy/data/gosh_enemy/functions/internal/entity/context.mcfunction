scoreboard players set #current gosh.en.tmp 0
execute if score @s gosh.en.scene matches 1 run execute store result score #round gosh.en.tmp run data get storage gosh_enemy:state scenes.test_a.active_round
execute if score @s gosh.en.scene matches 1 run execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:state scenes.test_a.clear_epoch
execute if score @s gosh.en.scene matches 1 if data storage gosh_enemy:state scenes.test_a{stopped:0b} if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run scoreboard players set #current gosh.en.tmp 1
execute if score @s gosh.en.scene matches 2 run execute store result score #round gosh.en.tmp run data get storage gosh_enemy:state scenes.test_b.active_round
execute if score @s gosh.en.scene matches 2 run execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:state scenes.test_b.clear_epoch
execute if score @s gosh.en.scene matches 2 if data storage gosh_enemy:state scenes.test_b{stopped:0b} if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run scoreboard players set #current gosh.en.tmp 1
execute if score @s gosh.en.scene matches 3 run execute store result score #round gosh.en.tmp run data get storage gosh_enemy:state scenes.s1.active_round
execute if score @s gosh.en.scene matches 3 run execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:state scenes.s1.clear_epoch
execute if score @s gosh.en.scene matches 3 if data storage gosh_enemy:state scenes.s1{stopped:0b} if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run scoreboard players set #current gosh.en.tmp 1
