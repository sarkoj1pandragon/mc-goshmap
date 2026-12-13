scoreboard players set #slot gosh.lo.tmp 2
data modify storage gosh_loadout:work selection set from storage gosh_loadout:work target.s2
data remove storage gosh_loadout:work original
data modify storage gosh_loadout:work original set from storage gosh_loadout:work inv[{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b,gosh_loadout_slot:2b}}]
function gosh_loadout:internal/slot/build_gun_nbt
data modify storage gosh_loadout:work new.s2 set from storage gosh_loadout:work gun_nbt
