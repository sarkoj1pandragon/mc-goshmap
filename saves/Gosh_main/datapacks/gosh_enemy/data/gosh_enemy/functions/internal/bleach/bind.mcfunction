tag @s add gosh.en.bleach
data merge entity @s {NoAI:1b}
execute store result score @s gosh.en.leg run data get storage gosh_enemy:state bleach.start.leg
execute if score @s gosh.en.leg matches 1..8 run effect give @s minecraft:speed infinite 4 true
execute if score @s gosh.en.leg matches 1..8 run tag @s add gosh.en.infiltrate
