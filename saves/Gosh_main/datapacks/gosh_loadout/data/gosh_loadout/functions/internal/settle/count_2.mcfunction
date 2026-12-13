data modify storage gosh_loadout:work stacks set value []
data modify storage gosh_loadout:work stacks append from storage gosh_loadout:work inv[{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b,gosh_loadout_slot:2b}}]
execute store result score #count gosh.lo.tmp run data get storage gosh_loadout:work stacks
execute store result score #held gosh.lo.tmp run clear @s tacz:modern_kinetic_gun{gosh_loadout_issued:1b,gosh_loadout_slot:2b} 0
execute unless score #held gosh.lo.tmp = #count gosh.lo.tmp run scoreboard players set #ok gosh.lo.tmp 0
execute if score #count gosh.lo.tmp matches 2.. run scoreboard players set #ok gosh.lo.tmp 0
execute if data storage gosh_loadout:work main[{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b,gosh_loadout_slot:2b}}] run scoreboard players add #free gosh.lo.tmp 1
execute if data storage gosh_loadout:work new.s2 run scoreboard players add #need gosh.lo.tmp 1
