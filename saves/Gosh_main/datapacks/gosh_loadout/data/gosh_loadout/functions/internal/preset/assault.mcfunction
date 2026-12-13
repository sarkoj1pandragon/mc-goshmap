data modify storage gosh_loadout:work target set value {s1:{id:5,muzzle:0,scope:2},s2:{id:2,muzzle:1,scope:1}}
scoreboard players set #replace1 gosh.lo.tmp 1
scoreboard players set #replace2 gosh.lo.tmp 1
function gosh_loadout:internal/settle/run
