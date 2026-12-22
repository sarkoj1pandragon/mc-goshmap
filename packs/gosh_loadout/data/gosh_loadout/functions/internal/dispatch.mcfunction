function gosh_loadout:internal/settle/init
scoreboard players set #slot gosh.lo.tmp 1
execute if score #action gosh.lo.tmp matches 21..27 run scoreboard players set #slot gosh.lo.tmp 2
scoreboard players operation #option gosh.lo.tmp = #action gosh.lo.tmp
execute if score #slot gosh.lo.tmp matches 1 run scoreboard players remove #option gosh.lo.tmp 10
execute if score #slot gosh.lo.tmp matches 2 run scoreboard players remove #option gosh.lo.tmp 20
execute if score #option gosh.lo.tmp matches 1..5 run function gosh_loadout:internal/slot/select_gun
execute if score #option gosh.lo.tmp matches 6 run function gosh_loadout:internal/slot/toggle_muzzle
execute if score #option gosh.lo.tmp matches 7 run function gosh_loadout:internal/slot/cycle_scope
execute if score #action gosh.lo.tmp matches 31 run function gosh_loadout:internal/preset/stealth
execute if score #action gosh.lo.tmp matches 32 run function gosh_loadout:internal/preset/cqb
execute if score #action gosh.lo.tmp matches 33 run function gosh_loadout:internal/preset/assault
execute if score #action gosh.lo.tmp matches 40 unless data storage gosh_loadout:runtime field_equip run function gosh_loadout:internal/ammo/resupply_only
function gosh_loadout:internal/settle/cleanup
function gosh_loadout:internal/panel
