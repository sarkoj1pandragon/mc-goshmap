# 22 RS-14 loop  每次只向当前路点前进，完成一圈回到第一个目标。
scoreboard players set #end gosh.en.tmp 5
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 positioned 392.5 0 -39.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 392.5 0 -47.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 421.5 0 -47.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 421.5 0 -39.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned 386.5 0 -39.5 run function gosh_enemy:internal/route/step
