advancement revoke @s only gosh_interact:table
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute positioned 0.5 -11 -444.5 unless entity @s[distance=..5] run return 0
execute unless block 0 -12 -445 refurbished_furniture:spruce_table run return 0
function gosh_interact:internal/task
execute unless data storage gosh_interact:work task{playable:1b,stage:15} run return 0
execute unless data storage gosh_interact:work task{card_eligible:1b} run tellraw @s {"text":"先解决怀特，再来拿卡。","color":"gray"}
execute unless data storage gosh_interact:work task{card_eligible:1b} run return 0
function gosh_interact:internal/card/grant
execute unless score #card gosh.it.tmp matches 1 run return 0
function gosh_interact:internal/door/open
data modify storage gosh_protocol:call packet set value {source:"interact",event:"table"}
function gosh_chapter:api/on_event
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s {"text":"暗门未确认开放，保留门禁卡，请再次右键长桌。","color":"yellow"}
execute unless data storage gosh_protocol:call result{ok:1b} unless data storage gosh_interact:work task{passage_open:1b} run function gosh_interact:internal/door/lock
execute if data storage gosh_protocol:call result{ok:1b} run tellraw @s {"text":"已取得门禁卡。穿过交易厅西南角的双开木门，爬梯出井。","color":"green"}
data remove storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
