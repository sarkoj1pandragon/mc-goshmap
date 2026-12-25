# 38 RS-14 pingpong  每次只向当前路点前进，完成一圈回到第一个目标。
scoreboard players set #end gosh.en.tmp 2
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 run scoreboard players set #turn gosh.en.tmp 33
execute if score #leg gosh.en.tmp matches 2 run scoreboard players set #turn gosh.en.tmp 33
execute if score #leg gosh.en.tmp matches 1 positioned 419.5 0 -25.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 388.5 0 -25.5 run function gosh_enemy:internal/route/step
