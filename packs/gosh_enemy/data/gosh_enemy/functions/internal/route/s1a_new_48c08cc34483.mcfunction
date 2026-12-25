# 42 RS-03 loop  从出生点出发，末段回到起点。
scoreboard players set #end gosh.en.tmp 6
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 positioned 35.5 0 -514.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 51.5 0 -514.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 51.5 0 -505.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 47.5 0 -505.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned 35.5 0 -505.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 6 positioned 35.5 0 -507.5 run function gosh_enemy:internal/route/step
