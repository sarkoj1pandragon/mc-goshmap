# 只认正式高点，不给地面敌人临时站上障碍物的加成。47 号为唯一无路线的箱顶固定哨。
execute if entity @s[tag=gosh.path.s1a_yard2_high] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s1a_new_06ed0d5d000a] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s1a_new_0c9537e7ec05] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s1b_sort_catwalk] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s2b_catwalk_w] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s2b_lens] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s2b_new_8296802c5740] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.path.s2b_new_da022eab453f] run tag @s add gosh.en.high
execute if entity @s[tag=gosh.en.hold,tag=!gosh.en.patrol,x=412,y=3,z=-32,dx=0,dy=0,dz=0] run tag @s add gosh.en.high
execute unless entity @s[tag=gosh.en.high] run return 0
# 只托高普通点的默认追踪上限，保留单独配置的更远距离。
execute store result score #highFollow gosh.en.tmp run attribute @s minecraft:generic.follow_range base get 100
execute if score #highFollow gosh.en.tmp matches ..3199 run attribute @s minecraft:generic.follow_range base set 32
