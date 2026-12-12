scoreboard players operation #amt gosh.lo.tmp = #d30_06 gosh.lo.tmp
scoreboard players operation #amt gosh.lo.tmp *= #minus gosh.lo.tmp
execute if score #d30_06 gosh.lo.tmp matches ..-1 run function gosh_loadout:internal/ammo/take_30_06
scoreboard players operation #amt gosh.lo.tmp = #d9mm gosh.lo.tmp
scoreboard players operation #amt gosh.lo.tmp *= #minus gosh.lo.tmp
execute if score #d9mm gosh.lo.tmp matches ..-1 run function gosh_loadout:internal/ammo/take_9mm
scoreboard players operation #amt gosh.lo.tmp = #d12g gosh.lo.tmp
scoreboard players operation #amt gosh.lo.tmp *= #minus gosh.lo.tmp
execute if score #d12g gosh.lo.tmp matches ..-1 run function gosh_loadout:internal/ammo/take_12g
scoreboard players operation #amt gosh.lo.tmp = #d762x39 gosh.lo.tmp
scoreboard players operation #amt gosh.lo.tmp *= #minus gosh.lo.tmp
execute if score #d762x39 gosh.lo.tmp matches ..-1 run function gosh_loadout:internal/ammo/take_762x39
