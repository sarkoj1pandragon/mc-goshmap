# 50 RS-03 pingpong  从出生点出发，末段回到起点。
scoreboard players set #end gosh.en.tmp 2
scoreboard players set #turn gosh.en.tmp 30
execute if score #leg gosh.en.tmp matches 1 positioned -49.5 0 -420.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned -49.5 0 -433.5 run function gosh_enemy:internal/route/step
