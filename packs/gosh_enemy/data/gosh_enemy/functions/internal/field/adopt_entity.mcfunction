execute store result score #adopt gosh.en.tmp run data get storage gosh_enemy:work adopting[0].member_id
execute if score @s gosh.en.member = #adopt gosh.en.tmp run scoreboard players operation @s gosh.en.zone = #field_zone gosh.en.tmp
data remove storage gosh_enemy:work adopting[0]
execute if data storage gosh_enemy:work adopting[0] unless score @s gosh.en.zone = #field_zone gosh.en.tmp run function gosh_enemy:internal/field/adopt_entity
