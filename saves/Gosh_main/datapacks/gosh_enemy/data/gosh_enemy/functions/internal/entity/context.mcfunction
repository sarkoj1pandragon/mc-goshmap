scoreboard players set #current gosh.en.tmp 0
execute if score @s gosh.en.scene matches 1 run execute store result score #round gosh.en.tmp run data get storage gosh_enemy:state scenes.test_a.active_round
execute if score @s gosh.en.scene matches 1 run execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:state scenes.test_a.clear_epoch
execute if score @s gosh.en.scene matches 1 if data storage gosh_enemy:state scenes.test_a{stopped:0b} if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run scoreboard players set #current gosh.en.tmp 1
execute if score @s gosh.en.scene matches 2 run execute store result score #round gosh.en.tmp run data get storage gosh_enemy:state scenes.test_b.active_round
execute if score @s gosh.en.scene matches 2 run execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:state scenes.test_b.clear_epoch
execute if score @s gosh.en.scene matches 2 if data storage gosh_enemy:state scenes.test_b{stopped:0b} if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run scoreboard players set #current gosh.en.tmp 1
execute if score @s gosh.en.scene matches 3 run execute store result score #round gosh.en.tmp run data get storage gosh_enemy:state field.active_round
execute if score @s gosh.en.scene matches 3 run execute store result score #epoch gosh.en.tmp run data get storage gosh_enemy:state field.clear_epoch
execute if score @s gosh.en.scene matches 3 if data storage gosh_enemy:state field{stopped:0b} if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run scoreboard players set #current gosh.en.tmp 1

# 同轮换区也会失效。旧区块重新加载时不能让旧兵复活。
execute if score @s gosh.en.scene matches 3 unless data storage gosh_enemy:state field.legacy store result score #field_zone gosh.en.tmp run data get storage gosh_enemy:state field.context.zone_epoch
execute if score @s gosh.en.scene matches 3 if score @s gosh.en.zone matches 4..5 if data storage gosh_enemy:state field{adopted:1b} run data modify storage gosh_enemy:work adopting set from storage gosh_enemy:state field.members
execute if score @s gosh.en.scene matches 3 if score @s gosh.en.zone matches 4..5 if data storage gosh_enemy:state field{adopted:1b} if data storage gosh_enemy:work adopting[0] run function gosh_enemy:internal/field/adopt_entity
execute if score @s gosh.en.scene matches 3 unless data storage gosh_enemy:state field.legacy unless score @s gosh.en.zone = #field_zone gosh.en.tmp run scoreboard players set #current gosh.en.tmp 0
