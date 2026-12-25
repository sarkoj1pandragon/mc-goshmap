advancement revoke @s only gosh_interact:plant
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute positioned 400.5 0.6 -86.5 unless entity @s[distance=..5] run return 0
execute positioned 400.5 0.6 -86.5 unless entity @e[type=minecraft:interaction,tag=gosh.it.plant,distance=..0.2] run return 0
function gosh_interact:internal/task
execute unless data storage gosh_interact:work task{scene:"s2",playable:1b,stage:40} run return 0
function gosh_interact:internal/warehouse/session
scoreboard players set #refill gosh.it.tmp 0
function gosh_interact:internal/warehouse/item/charge
execute unless score #valid gosh.it.tmp matches 1 run function gosh_interact:internal/warehouse/replace_charge
execute if score #refill gosh.it.tmp matches 1 run return 0
execute if score #refill gosh.it.tmp matches 1 run return 0
data modify storage gosh_protocol:call packet set value {source:"interact",event:"plant"}
function gosh_interact:internal/warehouse/send
