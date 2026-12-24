execute unless score #mode gosh.lo.tmp matches 3 unless score #mode gosh.lo.tmp matches 4 unless score #mode gosh.lo.tmp matches 6 run data modify storage gosh_loadout:state slots set from storage gosh_loadout:work target
execute unless score #mode gosh.lo.tmp matches 3 unless score #mode gosh.lo.tmp matches 2 unless score #mode gosh.lo.tmp matches 6 at @s run kill @e[type=minecraft:item,distance=..8,nbt={Item:{id:"tacz:modern_kinetic_gun",tag:{gosh_loadout_issued:1b}}}]
data modify storage gosh_protocol:call result set value {ok:1b}
execute if score #mode gosh.lo.tmp matches 1 run tellraw @s {"text":"配装已更新。","color":"green"}
execute if score #mode gosh.lo.tmp matches 2 run tellraw @s {"text":"配件已更新。","color":"green"}
execute if score #mode gosh.lo.tmp matches 3 run data modify storage gosh_protocol:call result.added set value 1b
execute if score #mode gosh.lo.tmp matches 3 if score #d30_06 gosh.lo.tmp matches 0 if score #d9mm gosh.lo.tmp matches 0 if score #d12g gosh.lo.tmp matches 0 if score #d762x39 gosh.lo.tmp matches 0 run data modify storage gosh_protocol:call result.added set value 0b
execute if score #mode gosh.lo.tmp matches 3 unless data storage gosh_loadout:work req{silent:1b} run tellraw @s {"text":"备弹已按当前补给难度补足。","color":"green"}
execute if score #mode gosh.lo.tmp matches 4 unless data storage gosh_loadout:work req{silent:1b} run tellraw @s {"text":"已恢复上次配装。","color":"green"}
execute if score #mode gosh.lo.tmp matches 5 run tellraw @s {"text":"已清除配装。","color":"green"}
execute if score #mode gosh.lo.tmp matches 6 run tellraw @s {"text":"已按当前调试额度重算背包备弹。","color":"aqua"}
