scoreboard players set #slow gosh.it.tmp 0
function gosh_interact:internal/warehouse/fixtures
execute if data storage gosh_interact:work task{power_cut:1b} run function gosh_interact:internal/warehouse/power/off
execute unless data storage gosh_interact:work task{power_cut:1b} run function gosh_interact:internal/warehouse/power/on
