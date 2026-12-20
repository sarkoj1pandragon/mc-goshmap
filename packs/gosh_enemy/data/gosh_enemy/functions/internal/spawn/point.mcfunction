scoreboard players add #found gosh.en.tmp 1
execute if data storage gosh_enemy:work unit{pause:2b} if data storage gosh_enemy:work single run data modify storage gosh_enemy:work out.reason set value "paused"
execute if data storage gosh_enemy:work unit{pause:2b} run return 0
scoreboard players set #used gosh.en.tmp 0
execute if data storage gosh_enemy:work unit.spawned_round run execute store result score #used gosh.en.tmp run data get storage gosh_enemy:work unit.spawned_round
execute if score #used gosh.en.tmp = #round gosh.en.tmp run return 0
function gosh_enemy:internal/identity/check
function gosh_enemy:internal/spawn/shape
execute if data storage gosh_enemy:work fail run function gosh_enemy:internal/error
execute if data storage gosh_enemy:work fail run return 0
execute unless data storage gosh_enemy:work unit{required:1b} if score #free gosh.en.tmp matches ..0 run data modify storage gosh_enemy:work out.deferred append from storage gosh_enemy:work unit.id
execute unless data storage gosh_enemy:work unit{required:1b} if score #free gosh.en.tmp matches ..0 run return 0
execute unless data storage gosh_enemy:work unit{required:1b} if score #slots gosh.en.tmp matches ..0 run data modify storage gosh_enemy:work out.deferred append from storage gosh_enemy:work unit.id
execute unless data storage gosh_enemy:work unit{required:1b} if score #slots gosh.en.tmp matches ..0 run return 0
data modify storage gosh_enemy:work member set value {source:"point",required:0b}
data modify storage gosh_enemy:work member.point_id set from storage gosh_enemy:work unit.id
data modify storage gosh_enemy:work member.required set from storage gosh_enemy:work unit.required
execute if data storage gosh_enemy:work s{code:3} run data modify storage gosh_enemy:work member.slot set from storage gosh_enemy:work req.slot
function gosh_enemy:internal/spawn/attempt
execute if data storage gosh_enemy:work fail run function gosh_enemy:internal/error
execute if data storage gosh_enemy:work fail run return 0
data modify storage gosh_enemy:work unit.spawned_round set from storage gosh_enemy:work s.active_round
execute unless data storage gosh_enemy:work unit{required:1b} run scoreboard players remove #free gosh.en.tmp 1
execute unless data storage gosh_enemy:work unit{required:1b} run scoreboard players remove #slots gosh.en.tmp 1
