execute store result score #index gosh.lo.tmp run data get storage gosh_loadout:work backup[0].Slot
execute store result score #count gosh.lo.tmp run data get storage gosh_loadout:work backup[0].Count
data modify storage gosh_loadout:work gun_nbt set from storage gosh_loadout:work backup[0].tag
data modify storage gosh_loadout:work ammo_nbt set from storage gosh_loadout:work backup[0].tag
execute if data storage gosh_loadout:work backup[0].tag.AmmoId run function gosh_loadout:internal/settle/restore_ammo
execute if data storage gosh_loadout:work backup[0].tag.gosh_loadout_issued run function gosh_loadout:internal/settle/restore_gun
data remove storage gosh_loadout:work backup[0]
execute if data storage gosh_loadout:work backup[0] run function gosh_loadout:internal/settle/put_back
