function gosh_hub:internal/tp/save_back
scoreboard players set #tp gosh.tp 0
execute if data storage gosh_hub:waypoints {slot2:{dim:"minecraft:overworld"}} in minecraft:overworld if entity @e[tag=gosh.warp.2,limit=1] run scoreboard players set #tp gosh.tp 1
execute if score #tp gosh.tp matches 1 in minecraft:overworld at @e[tag=gosh.warp.2,limit=1] run tp @s ~ ~ ~
execute if data storage gosh_hub:waypoints {slot2:{dim:"minecraft:the_nether"}} in minecraft:the_nether if entity @e[tag=gosh.warp.2,limit=1] run scoreboard players set #tp gosh.tp 1
execute if score #tp gosh.tp matches 1 in minecraft:the_nether at @e[tag=gosh.warp.2,limit=1] run tp @s ~ ~ ~
execute if data storage gosh_hub:waypoints {slot2:{dim:"minecraft:the_end"}} in minecraft:the_end if entity @e[tag=gosh.warp.2,limit=1] run scoreboard players set #tp gosh.tp 1
execute if score #tp gosh.tp matches 1 in minecraft:the_end at @e[tag=gosh.warp.2,limit=1] run tp @s ~ ~ ~
execute if score #tp gosh.tp matches 1 run tellraw @s [{"text":"已传送至传送点 2。","color":"green"}]
execute if score #tp gosh.tp matches 0 if data storage gosh_hub:waypoints slot2.pos run tellraw @s [{"text":"传送点 2 的标记丢失，请重新记录。","color":"red"}]
execute unless data storage gosh_hub:waypoints slot2.pos run tellraw @s [{"text":"传送点 2 还没有记录。","color":"red"}]
