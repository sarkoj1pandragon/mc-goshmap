# 仅备份本次可能改动的条目。保留原始 Slot、Count 与完整 tag。
data modify storage gosh_loadout:work backup set value []
execute if score #replace1 gosh.lo.tmp matches 1 run data modify storage gosh_loadout:work backup append from storage gosh_loadout:work inv[{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b,gosh_loadout_slot:1b}}]
execute if score #replace2 gosh.lo.tmp matches 1 run data modify storage gosh_loadout:work backup append from storage gosh_loadout:work inv[{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b,gosh_loadout_slot:2b}}]
execute unless score #mode gosh.lo.tmp matches 2 unless score #d30_06 gosh.lo.tmp matches 0 run data modify storage gosh_loadout:work backup append from storage gosh_loadout:work inv[{id:"tacz:ammo",tag:{AmmoId:"tacz:30_06"}}]
execute unless score #mode gosh.lo.tmp matches 2 unless score #d9mm gosh.lo.tmp matches 0 run data modify storage gosh_loadout:work backup append from storage gosh_loadout:work inv[{id:"tacz:ammo",tag:{AmmoId:"tacz:9mm"}}]
execute unless score #mode gosh.lo.tmp matches 2 unless score #d12g gosh.lo.tmp matches 0 run data modify storage gosh_loadout:work backup append from storage gosh_loadout:work inv[{id:"tacz:ammo",tag:{AmmoId:"tacz:12g"}}]
execute unless score #mode gosh.lo.tmp matches 2 unless score #d762x39 gosh.lo.tmp matches 0 run data modify storage gosh_loadout:work backup append from storage gosh_loadout:work inv[{id:"tacz:ammo",tag:{AmmoId:"tacz:762x39"}}]
