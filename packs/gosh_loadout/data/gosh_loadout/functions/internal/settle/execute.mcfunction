function gosh_loadout:internal/settle/backup
execute if score #replace1 gosh.lo.tmp matches 1 run clear @s tacz:modern_kinetic_gun{gosh_loadout_issued:1b,gosh_loadout_slot:1b}
execute if score #replace2 gosh.lo.tmp matches 1 run clear @s tacz:modern_kinetic_gun{gosh_loadout_issued:1b,gosh_loadout_slot:2b}
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/take
execute if data storage gosh_loadout:work new.s1 run function gosh_loadout:internal/settle/give_1
execute if data storage gosh_loadout:work new.s2 run function gosh_loadout:internal/settle/give_2
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/give
function gosh_loadout:internal/settle/verify
execute if score #ok gosh.lo.tmp matches 1 run function gosh_loadout:internal/settle/commit
execute if score #ok gosh.lo.tmp matches 0 run function gosh_loadout:internal/settle/rollback
