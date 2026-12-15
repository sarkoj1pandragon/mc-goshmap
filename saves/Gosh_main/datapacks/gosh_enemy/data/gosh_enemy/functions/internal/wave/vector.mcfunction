execute store result score #delta0 gosh.en.tmp run data get entity @s Pos[0] 64
scoreboard players operation #delta0 gosh.en.tmp -= #origin0 gosh.en.tmp
execute store result score #delta2 gosh.en.tmp run data get entity @s Pos[2] 64
scoreboard players operation #delta2 gosh.en.tmp -= #origin2 gosh.en.tmp
kill @s
