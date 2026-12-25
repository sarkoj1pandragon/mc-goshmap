# 仅处理本次导出的路线。已有 KubeJS 路线仍由原脚本负责。
execute if entity @s[tag=gosh.path.s2a_gate] run scoreboard players set @s gosh.en.route 17
execute if entity @s[tag=gosh.path.s2a_fence_w] run scoreboard players set @s gosh.en.route 18
execute if entity @s[tag=gosh.path.s2a_fence_e] run scoreboard players set @s gosh.en.route 19
execute if entity @s[tag=gosh.path.s2a_sparky] run scoreboard players set @s gosh.en.route 20
execute if entity @s[tag=gosh.path.s2a_dock_e] run scoreboard players set @s gosh.en.route 21
execute if entity @s[tag=gosh.path.s2b_ironclad_w] run scoreboard players set @s gosh.en.route 22
execute if entity @s[tag=gosh.path.s2b_ironclad_e] run scoreboard players set @s gosh.en.route 23
execute if entity @s[tag=gosh.path.s2b_catwalk_w] run scoreboard players set @s gosh.en.route 24
execute if entity @s[tag=gosh.path.s2b_lens] run scoreboard players set @s gosh.en.route 25
execute if entity @s[tag=gosh.path.s2b_butcher] run scoreboard players set @s gosh.en.route 27
execute if entity @s[tag=gosh.path.s1a_new_efe34924e28e] run scoreboard players set @s gosh.en.route 28
execute if entity @s[tag=gosh.path.s1a_new_5c9a5297220a] run scoreboard players set @s gosh.en.route 29
execute if entity @s[tag=gosh.path.s1a_new_824103056087] run scoreboard players set @s gosh.en.route 30
execute if entity @s[tag=gosh.path.s1a_new_94179b5eb32f] run scoreboard players set @s gosh.en.route 32
execute if entity @s[tag=gosh.path.s1a_new_717d12a37829] run scoreboard players set @s gosh.en.route 33
execute if entity @s[tag=gosh.path.s2a_new_d456f5ecb76b] run scoreboard players set @s gosh.en.route 34
execute if entity @s[tag=gosh.path.s2a_new_1350e48173d4] run scoreboard players set @s gosh.en.route 35
execute if entity @s[tag=gosh.path.s2b_new_8296802c5740] run scoreboard players set @s gosh.en.route 36
execute if entity @s[tag=gosh.path.s2b_new_50bf556abf67] run scoreboard players set @s gosh.en.route 37
execute if entity @s[tag=gosh.path.s2b_new_de64134b76b3] run scoreboard players set @s gosh.en.route 38
execute if entity @s[tag=gosh.path.s2b_new_ea63e361fb89] run scoreboard players set @s gosh.en.route 39
execute if entity @s[tag=gosh.path.s1a_new_0c9537e7ec05] run scoreboard players set @s gosh.en.route 40
execute if entity @s[tag=gosh.path.s1a_new_06ed0d5d000a] run scoreboard players set @s gosh.en.route 41
execute if entity @s[tag=gosh.path.s1a_new_48c08cc34483] run scoreboard players set @s gosh.en.route 42
execute if entity @s[tag=gosh.path.s1b_new_b016d967b61d] run scoreboard players set @s gosh.en.route 44
execute if entity @s[tag=gosh.path.s2b_new_da022eab453f] run scoreboard players set @s gosh.en.route 46
execute if entity @s[tag=gosh.path.s1a_new_9430c50448eb] run scoreboard players set @s gosh.en.route 49
execute if entity @s[tag=gosh.path.s1a_new_6f5d48dbada2] run scoreboard players set @s gosh.en.route 50
execute unless score @s gosh.en.route matches 17..50 run return 0
scoreboard players set @s gosh.en.leg 1
scoreboard players set @s gosh.en.lap 0
scoreboard players operation @s gosh.en.rest = @s gosh.en.route
scoreboard players set #stagger gosh.en.tmp 17
scoreboard players operation @s gosh.en.rest %= #stagger gosh.en.tmp
