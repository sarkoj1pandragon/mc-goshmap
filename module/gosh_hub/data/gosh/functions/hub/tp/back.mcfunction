execute if data storage gosh_hub:waypoints {back:{dim:"minecraft:overworld"}} in minecraft:overworld at @e[tag=gosh.back,limit=1] run tp @s ~ ~ ~
execute if data storage gosh_hub:waypoints {back:{dim:"minecraft:the_nether"}} in minecraft:the_nether at @e[tag=gosh.back,limit=1] run tp @s ~ ~ ~
execute if data storage gosh_hub:waypoints {back:{dim:"minecraft:the_end"}} in minecraft:the_end at @e[tag=gosh.back,limit=1] run tp @s ~ ~ ~
execute unless data storage gosh_hub:waypoints back run tellraw @s [{"text":"没有可返回的位置。","color":"red"}]
