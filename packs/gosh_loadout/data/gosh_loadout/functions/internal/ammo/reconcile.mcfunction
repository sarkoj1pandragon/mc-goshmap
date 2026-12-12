# 按两槽求和，9mm 可以来自两槽。
scoreboard players set #q30_06 gosh.lo.tmp 0
scoreboard players set #q9mm gosh.lo.tmp 0
scoreboard players set #q12g gosh.lo.tmp 0
scoreboard players set #q762x39 gosh.lo.tmp 0
execute if data storage gosh_loadout:state {tier:1} run function gosh_loadout:internal/ammo/tier_abundant
execute if data storage gosh_loadout:state {tier:2} run function gosh_loadout:internal/ammo/tier_standard
execute if data storage gosh_loadout:state {tier:3} run function gosh_loadout:internal/ammo/tier_tight
function gosh_loadout:internal/ammo/measure_30_06
function gosh_loadout:internal/ammo/measure_9mm
function gosh_loadout:internal/ammo/measure_12g
function gosh_loadout:internal/ammo/measure_762x39
