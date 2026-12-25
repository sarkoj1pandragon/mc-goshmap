scoreboard players set #refill gosh.it.tmp 1
execute unless data storage gosh_interact:work task{card_eligible:1b} run tellraw @s {"text":"本次访问缺少破门凭据。测试时可用 /goshchapter goto 40 重新进入主仓。","color":"yellow"}
execute unless data storage gosh_interact:work task{card_eligible:1b} run return 0
function gosh_interact:internal/warehouse/item/give_charge
execute if score #valid gosh.it.tmp matches 1 run tellraw @s {"text":"已补回 C4，重新右键安装。","color":"gold"}
