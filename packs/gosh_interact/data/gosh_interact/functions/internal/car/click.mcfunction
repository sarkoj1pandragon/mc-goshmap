advancement revoke @s only gosh_interact:car
execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
execute positioned -16.5 0 -377.5 unless entity @s[distance=..5.5] run return 0
function gosh_interact:internal/task
execute unless data storage gosh_interact:work task{playable:1b,stage:20,escaped:1b,card_verified:1b} run return 0
function gosh_interact:internal/card/verify
execute if score #card gosh.it.tmp matches 0 run function gosh_interact:internal/car/reissue
execute if score #card gosh.it.tmp matches 0 run return 0
execute if score #replaced gosh.it.tmp matches 1 run scoreboard players set #card gosh.it.tmp 0
scoreboard players set #replaced gosh.it.tmp 0
execute unless score #card gosh.it.tmp matches 1 run return 0
data modify storage gosh_protocol:call packet set value {source:"interact",event:"depart"}
function gosh_chapter:api/on_event
execute unless data storage gosh_protocol:call result{ok:1b} run tellraw @s {"text":"暂时去不了货仓。带上门禁卡，再右键车窗。","color":"yellow"}
data remove storage gosh_protocol:call result
data remove storage gosh_protocol:call packet
