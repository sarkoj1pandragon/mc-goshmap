# 电工只在本轮断电时离开原巡逻线。3～6 出门，7 等待合闸，随后原路返回。
execute if entity @s[tag=gosh.en.sparky] if score #grid gosh.en.tmp matches 1 if score @s gosh.en.zone = #gridZone gosh.en.tmp if score @s gosh.en.round = #gridRound gosh.en.tmp if score @s gosh.en.leg matches 1..2 run scoreboard players set @s gosh.en.leg 3
execute if score @s gosh.en.rest matches 1.. run scoreboard players remove @s gosh.en.rest 1
execute if score @s gosh.en.rest matches 1.. run return 0
scoreboard players operation #leg gosh.en.tmp = @s gosh.en.leg
execute if score @s gosh.en.route matches 17 run function gosh_enemy:internal/route/s2a_gate
execute if score @s gosh.en.route matches 18 run function gosh_enemy:internal/route/s2a_fence_w
execute if score @s gosh.en.route matches 19 run function gosh_enemy:internal/route/s2a_fence_e
execute if score @s gosh.en.route matches 20 if score #leg gosh.en.tmp matches 1..2 run function gosh_enemy:internal/route/s2a_sparky
execute if score @s gosh.en.route matches 20 if score #leg gosh.en.tmp matches 3.. run function gosh_enemy:internal/entity/switch
execute if score @s gosh.en.route matches 21 run function gosh_enemy:internal/route/s2a_dock_e
execute if score @s gosh.en.route matches 22 run function gosh_enemy:internal/route/s2b_ironclad_w
execute if score @s gosh.en.route matches 23 run function gosh_enemy:internal/route/s2b_ironclad_e
execute if score @s gosh.en.route matches 24 run function gosh_enemy:internal/route/s2b_catwalk_w
execute if score @s gosh.en.route matches 25 run function gosh_enemy:internal/route/s2b_lens
execute if score @s gosh.en.route matches 27 run function gosh_enemy:internal/route/s2b_butcher
execute if score @s gosh.en.route matches 28 run function gosh_enemy:internal/route/s1a_new_efe34924e28e
execute if score @s gosh.en.route matches 29 run function gosh_enemy:internal/route/s1a_new_5c9a5297220a
execute if score @s gosh.en.route matches 30 run function gosh_enemy:internal/route/s1a_new_824103056087
execute if score @s gosh.en.route matches 32 run function gosh_enemy:internal/route/s1a_new_94179b5eb32f
execute if score @s gosh.en.route matches 33 run function gosh_enemy:internal/route/s1a_new_717d12a37829
execute if score @s gosh.en.route matches 34 run function gosh_enemy:internal/route/s2a_new_d456f5ecb76b
execute if score @s gosh.en.route matches 35 run function gosh_enemy:internal/route/s2a_new_1350e48173d4
execute if score @s gosh.en.route matches 36 run function gosh_enemy:internal/route/s2b_new_8296802c5740
execute if score @s gosh.en.route matches 37 run function gosh_enemy:internal/route/s2b_new_50bf556abf67
execute if score @s gosh.en.route matches 38 run function gosh_enemy:internal/route/s2b_new_de64134b76b3
execute if score @s gosh.en.route matches 39 run function gosh_enemy:internal/route/s2b_new_ea63e361fb89
execute if score @s gosh.en.route matches 40 run function gosh_enemy:internal/route/s1a_new_0c9537e7ec05
execute if score @s gosh.en.route matches 41 run function gosh_enemy:internal/route/s1a_new_06ed0d5d000a
execute if score @s gosh.en.route matches 42 run function gosh_enemy:internal/route/s1a_new_48c08cc34483
execute if score @s gosh.en.route matches 44 run function gosh_enemy:internal/route/s1b_new_b016d967b61d
execute if score @s gosh.en.route matches 46 run function gosh_enemy:internal/route/s2b_new_da022eab453f
execute if score @s gosh.en.route matches 49 run function gosh_enemy:internal/route/s1a_new_9430c50448eb
execute if score @s gosh.en.route matches 50 run function gosh_enemy:internal/route/s1a_new_6f5d48dbada2
