scoreboard players set #door_ok gosh.ch.tmp 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute at @s unless entity @s[x=-0.5,y=-3.0,z=1.5,dx=12.0,dy=9.0,dz=12.0] run return 0
scoreboard players set #door_ok gosh.ch.tmp 1