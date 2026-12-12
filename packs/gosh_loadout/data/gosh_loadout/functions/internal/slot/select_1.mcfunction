execute store result score #old gosh.lo.tmp run data get storage gosh_loadout:work target.s1.id
execute store result score #other gosh.lo.tmp run data get storage gosh_loadout:work target.s2.id
execute if score #old gosh.lo.tmp = #option gosh.lo.tmp run tellraw @s {"text":"该槽已选中此项。","color":"gray"}
execute if score #other gosh.lo.tmp = #option gosh.lo.tmp run function gosh_loadout:internal/slot/swap
execute unless score #other gosh.lo.tmp = #option gosh.lo.tmp if score #option gosh.lo.tmp matches 1 run data modify storage gosh_loadout:work target.s1 set value {id:1,muzzle:1,scope:2}
execute unless score #other gosh.lo.tmp = #option gosh.lo.tmp if score #option gosh.lo.tmp matches 2 run data modify storage gosh_loadout:work target.s1 set value {id:2,muzzle:1,scope:1}
execute unless score #other gosh.lo.tmp = #option gosh.lo.tmp if score #option gosh.lo.tmp matches 3 run data modify storage gosh_loadout:work target.s1 set value {id:3,muzzle:1,scope:1}
execute unless score #other gosh.lo.tmp = #option gosh.lo.tmp if score #option gosh.lo.tmp matches 4 run data modify storage gosh_loadout:work target.s1 set value {id:4,muzzle:0,scope:0}
execute unless score #other gosh.lo.tmp = #option gosh.lo.tmp if score #option gosh.lo.tmp matches 5 run data modify storage gosh_loadout:work target.s1 set value {id:5,muzzle:0,scope:2}
scoreboard players set #replace1 gosh.lo.tmp 1
execute unless score #old gosh.lo.tmp = #option gosh.lo.tmp run function gosh_loadout:internal/settle/run
