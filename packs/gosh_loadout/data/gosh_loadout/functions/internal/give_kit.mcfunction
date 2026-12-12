function gosh_loadout:internal/settle/read
scoreboard players set #need gosh.lo.tmp 15
execute if score #need gosh.lo.tmp > #free gosh.lo.tmp run function gosh_loadout:internal/settle/no_space
execute if score #ok gosh.lo.tmp matches 1 run function gosh_loadout:internal/debug_kit
function gosh_loadout:internal/settle/cleanup
