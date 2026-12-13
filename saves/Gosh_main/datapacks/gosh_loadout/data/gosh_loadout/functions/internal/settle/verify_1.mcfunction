data modify storage gosh_loadout:work gun_nbt set from storage gosh_loadout:work new.s1
execute store success score #changed gosh.lo.tmp run data modify storage gosh_loadout:work gun_nbt set from entity @s Inventory[{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b,gosh_loadout_slot:1b}}].tag
execute if score #changed gosh.lo.tmp matches 1 run scoreboard players set #ok gosh.lo.tmp 0
