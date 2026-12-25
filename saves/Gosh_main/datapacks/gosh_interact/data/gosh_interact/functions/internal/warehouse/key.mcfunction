function gosh_interact:internal/card/verify
execute if score #card gosh.it.tmp matches 1 run return 0
scoreboard players set #refill gosh.it.tmp 1
execute unless data storage gosh_interact:work task{card_eligible:1b} run tellraw @s {"text":"没有本局门禁卡。试玩可用 /function gosh_chapter:api/live/test_warehouse 开始带装备测试。","color":"yellow"}
execute if data storage gosh_interact:work task{card_eligible:1b} run function gosh_interact:internal/card/grant
execute if score #card gosh.it.tmp matches 1 run tellraw @s {"text":"已补发门禁卡。再次右键读卡器开门。","color":"green"}
