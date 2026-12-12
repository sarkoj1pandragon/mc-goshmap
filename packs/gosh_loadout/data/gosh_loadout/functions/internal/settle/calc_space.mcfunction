# 背包外的枪不计为可用空格。仅被替换的主背包物品能释放空间。
execute if score #replace1 gosh.lo.tmp matches 1 run function gosh_loadout:internal/settle/count_1
execute if score #replace2 gosh.lo.tmp matches 1 run function gosh_loadout:internal/settle/count_2
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/count_30_06
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/count_9mm
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/count_12g
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/count_762x39
