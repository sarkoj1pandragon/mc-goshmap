function gosh_enemy:internal/entity/stale
execute if entity @s[tag=gosh.en.pursue] unless data storage gosh_enemy:runtime {info:{state:"active"}} run tag @s remove gosh.en.pursue
execute if entity @s[tag=gosh.en.owned] if data storage gosh_enemy:runtime {info:{state:"active"}} run function gosh_enemy:internal/entity/live
