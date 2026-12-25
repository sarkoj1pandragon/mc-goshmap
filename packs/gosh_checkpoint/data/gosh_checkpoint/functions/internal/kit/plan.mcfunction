scoreboard players set #delta gosh.cp.tmp 0
scoreboard players set #held gosh.cp.tmp -1
function #gosh_checkpoint:items
data modify storage gosh_protocol:call result set value {ok:0b,reason:"missing_item"}
execute if score #held gosh.cp.tmp matches ..-1 run return 0
execute if data storage gosh_checkpoint:work {mode:"medkits"} run scoreboard players operation #target gosh.cp.tmp > #held gosh.cp.tmp
execute if data storage gosh_checkpoint:work {mode:"jump"} run scoreboard players operation #target gosh.cp.tmp > #held gosh.cp.tmp
execute if data storage gosh_checkpoint:work {mode:"box"} run scoreboard players operation #target gosh.cp.tmp > #held gosh.cp.tmp
scoreboard players operation #delta gosh.cp.tmp = #target gosh.cp.tmp
scoreboard players operation #delta gosh.cp.tmp -= #held gosh.cp.tmp
# 副手算持有量。合成格、光标、护甲槽不作为可合并或可写的主背包格。
data modify storage gosh_checkpoint:work inv set from entity @s Inventory
data remove storage gosh_checkpoint:work inv[{Slot:100b}]
data remove storage gosh_checkpoint:work inv[{Slot:101b}]
data remove storage gosh_checkpoint:work inv[{Slot:102b}]
data remove storage gosh_checkpoint:work inv[{Slot:103b}]
data modify storage gosh_checkpoint:work kits set value []
data modify storage gosh_checkpoint:work kits append from storage gosh_checkpoint:work inv[{id:"gosh:medkit_field"}]
scoreboard players set #sum gosh.cp.tmp 0
scoreboard players set #reserve gosh.cp.tmp 0
execute if score #delta gosh.cp.tmp matches 1.. run scoreboard players set #reserve gosh.cp.tmp 1
execute if data storage gosh_checkpoint:work kits[0] run function gosh_checkpoint:internal/kit/stack
data remove storage gosh_checkpoint:work inv[{Slot:-106b}]
execute store result score #used gosh.cp.tmp run data get storage gosh_checkpoint:work inv
data remove storage gosh_checkpoint:work inv
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inventory_conflict"}
execute unless score #held gosh.cp.tmp = #sum gosh.cp.tmp run return 0
data modify storage gosh_protocol:call result.reason set value "no_space"
execute if data storage gosh_checkpoint:work {mode:"medkits"} if score #reserve gosh.cp.tmp matches 1 if score #used gosh.cp.tmp matches 36.. run return 0
execute if data storage gosh_checkpoint:work {mode:"jump",request:{no_loadout:1b}} if score #reserve gosh.cp.tmp matches 1 if score #used gosh.cp.tmp matches 36.. run return 0
data modify storage gosh_protocol:call result set value {ok:1b}
