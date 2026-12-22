execute unless score @s gosh.en.wait matches 0.. run scoreboard players set @s gosh.en.wait -1
scoreboard players add @s gosh.en.wait 1
execute if score @s gosh.en.wait < @s gosh.en.react run scoreboard players set #allow gosh.en.tmp 0
