function gosh_interact:internal/card/grant
execute if score #card gosh.it.tmp matches 1 run tellraw @s {"text":"已补发货仓门禁卡。再次右键车窗出发。","color":"green"}
execute if score #card gosh.it.tmp matches 1 run scoreboard players set #replaced gosh.it.tmp 1
