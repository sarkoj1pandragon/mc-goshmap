scoreboard players operation #size gosh.lo.tmp = #cap60 gosh.lo.tmp
scoreboard players operation #delta gosh.lo.tmp = #d762x39 gosh.lo.tmp
scoreboard players operation #remaining gosh.lo.tmp = #main762x39 gosh.lo.tmp
data modify storage gosh_loadout:work clean set value {AmmoId:"tacz:762x39"}
data modify storage gosh_loadout:work stacks set value []
data modify storage gosh_loadout:work stacks append from storage gosh_loadout:work main[{id:"tacz:ammo",tag:{AmmoId:"tacz:762x39"}}]
function gosh_loadout:internal/ammo/calc_space
