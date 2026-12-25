# 33 RS-03 pingpong  每次只向当前路点前进，完成一圈回到第一个目标。
scoreboard players set #end gosh.en.tmp 4
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 2 run scoreboard players set #turn gosh.en.tmp 28
execute if score #leg gosh.en.tmp matches 4 run scoreboard players set #turn gosh.en.tmp 28
execute if score #leg gosh.en.tmp matches 1 positioned -18.5 0 -511.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned -18.5 0 -505.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned -18.5 0 -511.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned -41.5 0 -511.5 run function gosh_enemy:internal/route/step
