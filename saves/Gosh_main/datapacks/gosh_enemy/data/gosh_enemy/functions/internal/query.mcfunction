function gosh_enemy:internal/counts
scoreboard players set #alive gosh.en.tmp 0
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned] if score @s gosh.en.scene = #scene gosh.en.tmp if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp run function gosh_enemy:internal/count_live
execute store result storage gosh_enemy:work out.alive int 1 run scoreboard players get #alive gosh.en.tmp
execute store result storage gosh_enemy:work out.occupied int 1 run scoreboard players get #total gosh.en.tmp
execute store result storage gosh_enemy:work out.normal_occupied int 1 run scoreboard players get #normal gosh.en.tmp
execute store result storage gosh_enemy:work out.reserved int 1 run scoreboard players get #reserve gosh.en.tmp
