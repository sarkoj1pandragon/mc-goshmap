execute store result score #held gosh.lo.tmp run clear @s tacz:ammo{AmmoId:"tacz:12g"} 0
scoreboard players set #off gosh.lo.tmp 0
execute store result score #off gosh.lo.tmp run data get storage gosh_loadout:work inv[{Slot:-106b,id:"tacz:ammo",tag:{AmmoId:"tacz:12g"}}].Count
scoreboard players operation #main gosh.lo.tmp = #held gosh.lo.tmp
scoreboard players operation #main gosh.lo.tmp -= #off gosh.lo.tmp
scoreboard players operation #main12g gosh.lo.tmp = #main gosh.lo.tmp
execute if score #topUp gosh.lo.tmp matches 1 run scoreboard players operation #q12g gosh.lo.tmp > #held gosh.lo.tmp
scoreboard players operation #d12g gosh.lo.tmp = #q12g gosh.lo.tmp
scoreboard players operation #d12g gosh.lo.tmp -= #held gosh.lo.tmp
