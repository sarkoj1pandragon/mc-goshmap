data modify entity @s Pos set from storage gosh_enemy:work unit.pos
execute at @s if loaded ~ ~ ~ run scoreboard players set #ok gosh.en.tmp 1
execute if score #ok gosh.en.tmp matches 1 if data storage gosh_enemy:work member{source:"wave"} at @s run function gosh_enemy:internal/wave/landing
kill @s
