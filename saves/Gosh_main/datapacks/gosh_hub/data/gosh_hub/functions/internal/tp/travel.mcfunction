execute unless entity @s[type=minecraft:player] run return 0
data remove storage gosh_hub:runtime arrived
execute unless data storage gosh_hub:runtime target.pos[2] run return 0
function gosh_hub:internal/tp/save_back
tag @a[tag=gosh.hub.traveler] remove gosh.hub.traveler
tag @s add gosh.hub.traveler
execute if data storage gosh_hub:runtime {target:{dim:"minecraft:overworld"}} in minecraft:overworld summon minecraft:marker run function gosh_hub:internal/tp/arrive
execute if data storage gosh_hub:runtime {target:{dim:"minecraft:the_nether"}} in minecraft:the_nether summon minecraft:marker run function gosh_hub:internal/tp/arrive
execute if data storage gosh_hub:runtime {target:{dim:"minecraft:the_end"}} in minecraft:the_end summon minecraft:marker run function gosh_hub:internal/tp/arrive
tag @s remove gosh.hub.traveler
execute if data storage gosh_hub:runtime {arrived:1b} unless data storage gosh_hub:runtime target.returning run data modify storage gosh_hub:waypoints back set from storage gosh_hub:runtime source
execute unless data storage gosh_hub:runtime {arrived:1b} run tellraw @s {"text":"传送失败，请确认目标位于原版三个维度。","color":"red"}
data remove storage gosh_hub:runtime source
data remove storage gosh_hub:runtime target
