# 44 RS-02 loop  从出生点出发，末段回到起点。
scoreboard players set #end gosh.en.tmp 5
scoreboard players set #turn gosh.en.tmp 3
execute if score #leg gosh.en.tmp matches 1 positioned 4.5 -8 -492.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 2 positioned 4.5 -8 -485.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 3 positioned -2.5 -8 -485.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 4 positioned -2.5 -8 -492.5 run function gosh_enemy:internal/route/step
execute if score #leg gosh.en.tmp matches 5 positioned -7.5 -8 -492.5 run function gosh_enemy:internal/route/step
