scoreboard players set #refill gosh.it.tmp 1
execute unless data storage gosh_interact:work task{card_eligible:1b} run tellraw @s {"text":"还不能补领 C4。先在交易厅拿卡，刷卡进主仓。","color":"yellow"}
execute unless data storage gosh_interact:work task{card_eligible:1b} run return 0
function gosh_interact:internal/warehouse/item/give_charge
execute if score #valid gosh.it.tmp matches 1 run tellraw @s {"text":"已补发 C4。再右键一次防爆门就能安放。","color":"gold"}
