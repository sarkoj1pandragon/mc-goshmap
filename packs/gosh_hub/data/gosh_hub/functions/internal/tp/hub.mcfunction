function gosh_hub:internal/tp/save_back
execute in minecraft:overworld at @e[tag=gosh.hub.center,limit=1] run tp @s ~ ~ ~ 0 0
execute in minecraft:overworld if entity @e[tag=gosh.hub.center] run tellraw @s [{"text":"已回到 GOSH 起始小屋。","color":"green"}]
execute in minecraft:overworld unless entity @e[tag=gosh.hub.center] run tellraw @s [{"text":"找不到小屋传送点，请执行 /function gosh_hub:api/rebuild。","color":"red"}]
