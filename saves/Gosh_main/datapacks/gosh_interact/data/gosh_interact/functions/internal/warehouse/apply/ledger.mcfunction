function gosh_interact:internal/warehouse/item/ledger
execute unless score #valid gosh.it.tmp matches 1 run return 0
execute unless block 400 0 -101 refurbished_furniture:dark_oak_desk run return 0
function gosh_interact:internal/warehouse/door/rear_open
execute unless block 399 0 -108 minecraft:iron_door[open=true] run return 0
execute unless block 400 0 -108 minecraft:iron_door[open=true] run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
