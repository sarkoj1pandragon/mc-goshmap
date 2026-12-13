function gosh_loadout:internal/close_sessions
function gosh_loadout:internal/settle/init
scoreboard players set #mode gosh.lo.tmp 5
scoreboard players set #replace1 gosh.lo.tmp 1
scoreboard players set #replace2 gosh.lo.tmp 1
data modify storage gosh_loadout:work target set value {s1:{id:0,muzzle:0,scope:0},s2:{id:0,muzzle:0,scope:0}}
function gosh_loadout:internal/settle/run
function gosh_loadout:internal/settle/cleanup
