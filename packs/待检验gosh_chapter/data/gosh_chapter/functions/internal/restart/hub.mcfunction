# 起始小屋原点位于地板层。南门前第二格是平整木板，面朝北侧的门。
scoreboard players set #hub_ready gosh.ch.tmp 0
execute in minecraft:overworld at @e[type=minecraft:marker,tag=gosh.hub.origin,limit=1] align xyz positioned ~ ~1 ~7 if block ~ ~-1 ~ #minecraft:planks if block ~ ~ ~ minecraft:air if block ~ ~1 ~ minecraft:air run scoreboard players set #hub_ready gosh.ch.tmp 1
