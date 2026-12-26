execute store result score #held gosh.lo.tmp run clear @s tacz:ammo{AmmoId:"tacz:762x39"} 0
scoreboard players set #off gosh.lo.tmp 0
execute store result score #off gosh.lo.tmp run data get storage gosh_loadout:work inv[{Slot:-106b,id:"tacz:ammo",tag:{AmmoId:"tacz:762x39"}}].Count
scoreboard players operation #main gosh.lo.tmp = #held gosh.lo.tmp
scoreboard players operation #main gosh.lo.tmp -= #off gosh.lo.tmp
scoreboard players operation #main762x39 gosh.lo.tmp = #main gosh.lo.tmp
execute if score #topUp gosh.lo.tmp matches 1 run scoreboard players operation #q762x39 gosh.lo.tmp > #held gosh.lo.tmp
scoreboard players operation #d762x39 gosh.lo.tmp = #q762x39 gosh.lo.tmp
scoreboard players operation #d762x39 gosh.lo.tmp -= #held gosh.lo.tmp
