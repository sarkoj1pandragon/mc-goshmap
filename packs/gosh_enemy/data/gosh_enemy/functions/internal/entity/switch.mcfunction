# 配电房内侧检修位。只在室内且未接敌时移动，恢复供电必须由章节再次核实到位。
execute unless entity @s[x=357,y=0,z=-5,dx=6,dy=1,dz=7,nbt={NoAI:1b}] run return 0
execute positioned 363.5 0 -1.5 if entity @s[distance=..0.82] run return 0
execute if block ~ ~-0.2 ~ minecraft:air run return 0
execute store result score #switchZ gosh.en.tmp run data get entity @s Pos[2]
execute if score #switchZ gosh.en.tmp matches ..-3 if block ~ ~ ~0.46 #gosh_enemy:patrol_clear if block ~ ~1 ~0.46 #gosh_enemy:patrol_clear run tp @s ~ ~ ~0.09 0 0
execute if score #switchZ gosh.en.tmp matches -1.. if block ~ ~ ~-0.46 #gosh_enemy:patrol_clear if block ~ ~1 ~-0.46 #gosh_enemy:patrol_clear run tp @s ~ ~ ~-0.09 180 0
execute if score #switchZ gosh.en.tmp matches -2 if block ~0.52 ~ ~ #gosh_enemy:patrol_clear if block ~0.52 ~1 ~ #gosh_enemy:patrol_clear run tp @s ~0.09 ~ ~ -90 0
