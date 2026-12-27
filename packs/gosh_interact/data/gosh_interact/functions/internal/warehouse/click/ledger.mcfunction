advancement revoke @s only gosh_interact:ledger
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute positioned 400.5 1 -100.5 unless entity @s[distance=..5] run return 0
execute positioned 400.5 1 -100.5 unless entity @e[type=minecraft:interaction,tag=gosh.it.ledger,distance=..0.2] run return 0
function gosh_interact:internal/task
execute unless data storage gosh_interact:work task{scene:"s2",playable:1b,warehouse:{breached:1b}} run return 0
function gosh_interact:internal/warehouse/session
scoreboard players set #refill gosh.it.tmp 0
execute unless data storage gosh_interact:work task.warehouse{butcher_dead:1b} run tellraw @s {"text":"先解决账本室里的屠夫。","color":"yellow"}
execute unless data storage gosh_interact:work task.warehouse{butcher_dead:1b} run return 0
function gosh_interact:internal/warehouse/item/give_ledger
execute unless score #valid gosh.it.tmp matches 1 run return 0
execute if data storage gosh_interact:work task{ledger_verified:1b} run tellraw @s {"text":"账本带好了。去后门右键皮卡撤离。","color":"green"}
execute if data storage gosh_interact:work task{ledger_verified:1b} run return 0
execute if score #refill gosh.it.tmp matches 1 run return 0
data modify storage gosh_protocol:call packet set value {source:"interact",event:"ledger"}
function gosh_interact:internal/warehouse/send
