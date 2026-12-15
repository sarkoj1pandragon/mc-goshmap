scoreboard players set #s0_arrive_ok gosh.ch.tmp 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute at @s unless entity @s[x=-6.0,y=-2.0,z=-6.0,dx=12.0,dy=7.0,dz=10.0] run return 0
scoreboard players set #s0_arrive_ok gosh.ch.tmp 1
