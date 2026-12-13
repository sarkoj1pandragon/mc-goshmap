execute unless data storage gosh_hub:runtime {info:{state:"active"}} run return 0
execute unless entity @s[type=minecraft:player] run return 0
execute if data storage gosh_hub:waypoints {back:{dim:"minecraft:overworld"}} unless data storage gosh_hub:waypoints back.pos in minecraft:overworld run data modify storage gosh_hub:waypoints back.pos set from entity @e[type=minecraft:marker,tag=gosh.back,tag=gosh.protected,distance=0..,limit=1] Pos
execute if data storage gosh_hub:waypoints {back:{dim:"minecraft:the_nether"}} unless data storage gosh_hub:waypoints back.pos in minecraft:the_nether run data modify storage gosh_hub:waypoints back.pos set from entity @e[type=minecraft:marker,tag=gosh.back,tag=gosh.protected,distance=0..,limit=1] Pos
execute if data storage gosh_hub:waypoints {back:{dim:"minecraft:the_end"}} unless data storage gosh_hub:waypoints back.pos in minecraft:the_end run data modify storage gosh_hub:waypoints back.pos set from entity @e[type=minecraft:marker,tag=gosh.back,tag=gosh.protected,distance=0..,limit=1] Pos
execute unless data storage gosh_hub:waypoints back.pos run tellraw @s {"text":"没有可返回的位置。","color":"red"}
execute unless data storage gosh_hub:waypoints back.pos run return 0
data modify storage gosh_hub:runtime target set from storage gosh_hub:waypoints back
data modify storage gosh_hub:runtime target.returning set value 1b
function gosh_hub:internal/tp/travel
