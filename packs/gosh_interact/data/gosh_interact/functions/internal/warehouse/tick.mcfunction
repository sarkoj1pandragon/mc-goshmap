function gosh_interact:internal/warehouse/session
execute store success score #new gosh.it.tmp run data modify storage gosh_interact:state session set from storage gosh_interact:work session
execute if score #new gosh.it.tmp matches 1 run function gosh_interact:internal/warehouse/enter
scoreboard players add #slow gosh.it.tmp 5
execute if score #slow gosh.it.tmp matches 40.. run function gosh_interact:internal/warehouse/sync
function gosh_interact:internal/warehouse/doors
function gosh_interact:internal/warehouse/place
