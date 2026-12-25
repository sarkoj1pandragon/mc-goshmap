function gosh_interact:internal/warehouse/clear
data modify storage gosh_interact:state session set from storage gosh_interact:work session
execute if data storage gosh_interact:work task{stage:30,card_eligible:1b} run function gosh_interact:internal/card/grant
execute if data storage gosh_interact:work task{stage:40,card_eligible:1b} run function gosh_interact:internal/card/grant
execute if data storage gosh_interact:work task{stage:30,card_eligible:1b} run function gosh_interact:internal/warehouse/item/give_charge
execute if data storage gosh_interact:work task{stage:40,card_eligible:1b} unless data storage gosh_interact:work task.warehouse.fuse unless data storage gosh_interact:work task.warehouse{breached:1b} run function gosh_interact:internal/warehouse/item/give_charge
execute if data storage gosh_interact:work task{stage:50,ledger_verified:1b} run function gosh_interact:internal/warehouse/item/give_ledger
execute if data storage gosh_interact:work task{stage:30} run tellraw @s {"text":"西翼配电箱可断电。西门可潜入，正门开闸会报警。","color":"aqua"}
scoreboard players set #slow gosh.it.tmp 40
