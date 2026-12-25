execute store result score #shutter gosh.ch.tmp run data get storage gosh_chapter:state run.facts.warehouse.rolling
scoreboard players remove #shutter gosh.ch.tmp 1
execute store result storage gosh_chapter:state run.facts.warehouse.rolling int 1 run scoreboard players get #shutter gosh.ch.tmp
execute if score #shutter gosh.ch.tmp matches 1.. run return 0
data modify storage gosh_chapter:state run.facts.warehouse.front set value 1b
data remove storage gosh_chapter:state run.facts.warehouse.rolling
playsound minecraft:block.iron_door.open block @s 400 1 -20 0.6 0.8
