scoreboard players set #ring gosh.al.tmp 0
scoreboard players set #beep gosh.al.tmp 0
scoreboard players set #delay gosh.al.tmp 0
scoreboard players set #pct gosh.al.tmp 0
scoreboard players set #mode gosh.al.tmp 0
scoreboard players set #peak gosh.al.tmp 0
scoreboard players set #latched gosh.al.tmp 0
data remove storage gosh_alarm:runtime meters
data remove storage gosh_alarm:runtime gun
bossbar set gosh_alarm:warning visible false
bossbar set gosh_alarm:warning players
function gosh_alarm:internal/lamps/off
