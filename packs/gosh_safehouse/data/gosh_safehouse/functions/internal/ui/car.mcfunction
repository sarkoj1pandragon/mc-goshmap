scoreboard players set @s gosh.sh.car_cd 40
playsound minecraft:block.iron_door.close master @s ~ ~ ~ 0.8 0.8
data modify storage gosh_safehouse:runtime can_depart set value 1b
execute if data storage gosh_protocol:catalog current.status[{id:"gosh_loadout",state:"active"}] run function gosh_safehouse:internal/ui/check_ready
execute if data storage gosh_safehouse:runtime {can_depart:1b} run function gosh_safehouse:internal/ui/depart
data remove storage gosh_safehouse:runtime can_depart
