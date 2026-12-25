# 46 RS-14 pingpong  从出生点出发，末段回到起点。
scoreboard players set #end gosh.en.tmp 6
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 3 run scoreboard players set #turn gosh.en.tmp 28
execute if score #leg gosh.en.tmp matches 6 run scoreboard players set #turn gosh.en.tmp 28
execute if score #leg gosh.en.tmp matches 1 positioned 405.5 3 -56.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 405.5 3 -55.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned 410.5 3 -55.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned 405.5 3 -55.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned 405.5 3 -56.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 6 positioned 401.5 3 -56.5 run function gosh_enemy:internal/route/step
