execute unless block 400 0 -88 minecraft:iron_door run return 0
execute unless block 400 0 -89 minecraft:iron_block run return 0
function gosh_interact:internal/warehouse/item/charge
execute unless score #valid gosh.it.tmp matches 1 run return 0
execute store success storage gosh_protocol:call result.ok byte 1 run clear @s minecraft:firework_star{gosh_interact:"c4_charge"} 1
execute if data storage gosh_protocol:call result{ok:1b} run data remove storage gosh_interact:state charge
