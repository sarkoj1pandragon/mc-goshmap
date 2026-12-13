data modify storage gosh_loadout:work target set value {s1:{id:4,muzzle:0,scope:0},s2:{id:3,muzzle:1,scope:1}}
scoreboard players set #replace1 gosh.lo.tmp 1
scoreboard players set #replace2 gosh.lo.tmp 1
function gosh_loadout:internal/settle/run
