# 19 RS-11 pingpong  每次只向当前路点前进，完成一圈回到第一个目标。
scoreboard players set #end gosh.en.tmp 4
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 2 run scoreboard players set #turn gosh.en.tmp 29
execute if score #leg gosh.en.tmp matches 4 run scoreboard players set #turn gosh.en.tmp 29
execute if score #leg gosh.en.tmp matches 1 positioned 430.5 0 -3.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 430.5 0 5.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 430.5 0 -3.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 420.5 0 -3.5 run function gosh_enemy:internal/route/step
