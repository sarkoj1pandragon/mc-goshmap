# Inventory 快照包含副手。容量计算只保留 Slot 0..35。
data modify storage gosh_loadout:work inv set from entity @s Inventory
data modify storage gosh_loadout:work main set from storage gosh_loadout:work inv
data remove storage gosh_loadout:work main[{Slot:-106b}]
data remove storage gosh_loadout:work main[{Slot:100b}]
data remove storage gosh_loadout:work main[{Slot:101b}]
data remove storage gosh_loadout:work main[{Slot:102b}]
data remove storage gosh_loadout:work main[{Slot:103b}]
scoreboard players set #free gosh.lo.tmp 36
execute store result score #used gosh.lo.tmp run data get storage gosh_loadout:work main
scoreboard players operation #free gosh.lo.tmp -= #used gosh.lo.tmp
scoreboard players set #need gosh.lo.tmp 0
scoreboard players set #ok gosh.lo.tmp 1
