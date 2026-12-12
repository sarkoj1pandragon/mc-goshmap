scoreboard players operation #size gosh.lo.tmp = #cap36 gosh.lo.tmp
scoreboard players operation #delta gosh.lo.tmp = #d12g gosh.lo.tmp
scoreboard players operation #remaining gosh.lo.tmp = #main12g gosh.lo.tmp
data modify storage gosh_loadout:work clean set value {AmmoId:"tacz:12g"}
data modify storage gosh_loadout:work stacks set value []
data modify storage gosh_loadout:work stacks append from storage gosh_loadout:work main[{id:"tacz:ammo",tag:{AmmoId:"tacz:12g"}}]
function gosh_loadout:internal/ammo/calc_space
