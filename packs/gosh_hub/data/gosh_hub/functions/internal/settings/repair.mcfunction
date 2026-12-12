kill @e[tag=gosh.hub.entity]
execute at @e[tag=gosh.hub.origin,limit=1] run function gosh_hub:internal/build/entities
execute if entity @e[tag=gosh.hub.origin] run tellraw @s [{"text":"终端实体已重置。","color":"green"}]
execute unless entity @e[tag=gosh.hub.origin] run tellraw @s [{"text":"找不到小屋原点，无法修复终端。","color":"red"}]
function gosh_hub:api/settings
