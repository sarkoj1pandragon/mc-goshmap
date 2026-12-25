execute unless loaded 365 2 -2 run return 0
execute unless block 365 1 -2 minecraft:waxed_exposed_cut_copper run return 0
execute unless block 365 2 -2 minecraft:redstone_lamp run return 0
function gosh_interact:internal/warehouse/power/on
execute if block 365 2 -2 minecraft:redstone_lamp[lit=true] if block 358 4 -3 minecraft:redstone_lamp[lit=true] run data modify storage gosh_protocol:call result set value {ok:1b}
