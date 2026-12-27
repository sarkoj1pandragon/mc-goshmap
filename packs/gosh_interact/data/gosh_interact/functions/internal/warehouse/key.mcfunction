function gosh_interact:internal/card/verify
execute if score #card gosh.it.tmp matches 1 run return 0
scoreboard players set #refill gosh.it.tmp 1
execute unless data storage gosh_interact:work task{card_eligible:1b} run tellraw @s {"text":"没有货仓门禁卡。先解决怀特，再去交易厅长桌拿卡。","color":"yellow"}
execute if data storage gosh_interact:work task{card_eligible:1b} run function gosh_interact:internal/card/grant
execute if score #card gosh.it.tmp matches 1 run tellraw @s {"text":"门禁卡补好了。再右键一次读卡器开门。","color":"green"}
