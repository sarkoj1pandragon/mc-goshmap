advancement revoke @s only gosh_interact:evac
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute positioned 402.4 0.55 -123.5 unless entity @s[distance=..5] run return 0
execute positioned 402.4 0.55 -123.5 unless entity @e[type=minecraft:interaction,tag=gosh.it.evac,distance=..0.2] run return 0
function gosh_interact:internal/task
execute unless data storage gosh_interact:work task{scene:"s2",playable:1b,stage:50,ledger_verified:1b} run return 0
function gosh_interact:internal/warehouse/session
scoreboard players set #refill gosh.it.tmp 0
function gosh_interact:internal/warehouse/item/ledger
execute unless score #valid gosh.it.tmp matches 1 run tellraw @s {"text":"得带上这次的账本。回账本室右键长桌补领。","color":"yellow"}
execute unless score #valid gosh.it.tmp matches 1 run return 0
execute if score #refill gosh.it.tmp matches 1 run return 0
data modify storage gosh_protocol:call packet set value {source:"interact",event:"evac"}
function gosh_interact:internal/warehouse/send
