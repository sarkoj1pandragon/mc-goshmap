execute in minecraft:overworld if entity @e[tag=gosh.hub.origin] at @e[tag=gosh.hub.origin,limit=1] run function gosh:hub/install
execute in minecraft:overworld if entity @e[tag=gosh.hub.origin] run tellraw @s [{"text":"小屋已重建。","color":"green"}]
execute in minecraft:overworld unless entity @e[tag=gosh.hub.origin] run tellraw @s [{"text":"找不到小屋原点，请用 install 重新指定位置。","color":"red"}]
