execute store result score #count gosh.lo.tmp run data get storage gosh_loadout:work stacks[0].Count
scoreboard players operation #remaining gosh.lo.tmp -= #count gosh.lo.tmp
execute if score #excess gosh.lo.tmp >= #count gosh.lo.tmp run scoreboard players add #free gosh.lo.tmp 1
scoreboard players operation #excess gosh.lo.tmp -= #count gosh.lo.tmp
# 带额外标签的同口径物品不能合并，不计其空余容量。
execute store success score #extra gosh.lo.tmp run data modify storage gosh_loadout:work stacks[0].tag set from storage gosh_loadout:work clean
execute if score #extra gosh.lo.tmp matches 0 run scoreboard players operation #room gosh.lo.tmp += #size gosh.lo.tmp
execute if score #extra gosh.lo.tmp matches 0 run scoreboard players operation #room gosh.lo.tmp -= #count gosh.lo.tmp
data remove storage gosh_loadout:work stacks[0]
execute if data storage gosh_loadout:work stacks[0] run function gosh_loadout:internal/ammo/stack
