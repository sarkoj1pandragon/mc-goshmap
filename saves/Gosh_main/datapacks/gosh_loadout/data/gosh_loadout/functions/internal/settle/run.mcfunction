function gosh_loadout:internal/settle/read
data modify storage gosh_loadout:work new set value {}
execute if score #replace1 gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s1{id:0} run function gosh_loadout:internal/slot/build_1
execute if score #replace2 gosh.lo.tmp matches 1 unless data storage gosh_loadout:work target.s2{id:0} run function gosh_loadout:internal/slot/build_2
execute unless score #mode gosh.lo.tmp matches 2 run function gosh_loadout:internal/ammo/reconcile
function gosh_loadout:internal/settle/calc_space
data modify storage gosh_protocol:call result set value {ok:0b,reason:"inventory_conflict"}
execute if score #ok gosh.lo.tmp matches 0 run tellraw @s {"text":"背包内有重复标记或物品仍在合成栏、光标上，请整理后重试。","color":"red"}
execute if score #ok gosh.lo.tmp matches 1 if score #need gosh.lo.tmp > #free gosh.lo.tmp run function gosh_loadout:internal/settle/no_space
execute if score #ok gosh.lo.tmp matches 1 run function gosh_loadout:internal/settle/execute
