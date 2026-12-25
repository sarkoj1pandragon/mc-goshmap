# 23 RS-14 loop  每次只向当前路点前进，完成一圈回到第一个目标。
scoreboard players set #end gosh.en.tmp 8
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 positioned 414.5 0 -64.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 421.5 0 -64.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 421.5 0 -73.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 404.5 0 -73.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned 405.5 0 -73.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 6 positioned 405.5 0 -58.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 7 positioned 414.5 0 -58.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 8 positioned 414.5 0 -55.5 run function gosh_enemy:internal/route/step
