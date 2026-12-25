# 39 RS-14 loop  每次只向当前路点前进，完成一圈回到第一个目标。
scoreboard players set #end gosh.en.tmp 4
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 positioned 399.5 0 -85.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 399.5 0 -79.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 391.5 0 -79.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 391.5 0 -85.5 run function gosh_enemy:internal/route/step
