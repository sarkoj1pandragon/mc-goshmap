scoreboard players remove #delay gosh.al.tmp 1
execute unless score #delay gosh.al.tmp matches 0 run return 0
scoreboard players operation #shot gosh.al.tmp = #delayedShot gosh.al.tmp
function gosh_alarm:internal/trigger
