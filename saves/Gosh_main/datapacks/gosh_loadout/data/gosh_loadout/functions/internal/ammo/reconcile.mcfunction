# 按两槽求和，9mm 可以来自两槽；备弹额度动态读取自 gosh_loadout:state quotas。
function gosh_loadout:internal/ammo/ensure_quotas
scoreboard players set #q30_06 gosh.lo.tmp 0
scoreboard players set #q9mm gosh.lo.tmp 0
scoreboard players set #q12g gosh.lo.tmp 0
scoreboard players set #q762x39 gosh.lo.tmp 0
data remove storage gosh_loadout:work q
execute if data storage gosh_loadout:state {tier:1} run data modify storage gosh_loadout:work q set from storage gosh_loadout:state quotas.t1
execute if data storage gosh_loadout:state {tier:2} run data modify storage gosh_loadout:work q set from storage gosh_loadout:state quotas.t2
execute if data storage gosh_loadout:state {tier:3} run data modify storage gosh_loadout:work q set from storage gosh_loadout:state quotas.t3
function gosh_loadout:internal/ammo/sum_slots
data remove storage gosh_loadout:work q
function gosh_loadout:internal/ammo/measure_30_06
function gosh_loadout:internal/ammo/measure_9mm
function gosh_loadout:internal/ammo/measure_12g
function gosh_loadout:internal/ammo/measure_762x39
