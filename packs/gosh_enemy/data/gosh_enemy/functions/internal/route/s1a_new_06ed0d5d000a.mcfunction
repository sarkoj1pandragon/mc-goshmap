# 41 RS-03 pingpong  从出生点出发，末段回到起点。
scoreboard players set #end gosh.en.tmp 2
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 run scoreboard players set #turn gosh.en.tmp 34
execute if score #leg gosh.en.tmp matches 2 run scoreboard players set #turn gosh.en.tmp 34
execute if score #leg gosh.en.tmp matches 1 positioned -23.5 6 -482.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned -23.5 6 -487.5 run function gosh_enemy:internal/route/step
