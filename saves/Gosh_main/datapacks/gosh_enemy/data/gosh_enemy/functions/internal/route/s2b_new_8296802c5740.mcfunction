# 36 RS-11 东行看南侧，西行看北侧。北沿绕开 x=400 的吊灯。
scoreboard players set #end gosh.en.tmp 7
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 2 run scoreboard players set #turn gosh.en.tmp 31
execute if score #leg gosh.en.tmp matches 7 run scoreboard players set #turn gosh.en.tmp 31
execute if score #leg gosh.en.tmp matches 1 positioned 383.5 6 -46.1 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 411.5 6 -46.1 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 411.5 6 -48.9 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 402.5 6 -48.9 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned 400.5 6 -47.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 6 positioned 398.5 6 -48.9 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 7 positioned 383.5 6 -48.9 run function gosh_enemy:internal/route/step
