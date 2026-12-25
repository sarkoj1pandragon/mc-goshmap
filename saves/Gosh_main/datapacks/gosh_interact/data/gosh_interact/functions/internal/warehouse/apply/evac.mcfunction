function gosh_interact:internal/warehouse/item/ledger
execute unless score #valid gosh.it.tmp matches 1 run return 0
execute unless block 403 1 -124 minecraft:gray_stained_glass run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
