scoreboard players set #s1_arrive_ok gosh.ch.tmp 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute at @s unless entity @s[x=-25.5,y=-6.0,z=-379.5,dx=12.0,dy=12.0,dz=12.0] run return 0
scoreboard players set #s1_arrive_ok gosh.ch.tmp 1