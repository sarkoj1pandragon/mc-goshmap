function gosh_enemy:internal/field/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work out.ok set value 0b
data modify storage gosh_enemy:work out.reason set value "invalid_member"
execute unless data storage gosh_enemy:work req.point.id run return 0
execute unless data storage gosh_enemy:work req.slot run return 0
execute store result score #index gosh.en.tmp run data get storage gosh_enemy:work req.slot 1
execute unless score #index gosh.en.tmp matches 1..1024 run return 0
execute store result storage gosh_enemy:work cmp int 1 run scoreboard players get #index gosh.en.tmp
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.slot
execute if score #diff gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:work unit set from storage gosh_enemy:work req.point
data remove storage gosh_enemy:work unit.spawned_round
data remove storage gosh_enemy:work unit.pause
data modify storage gosh_enemy:work receipts set from storage gosh_enemy:work s.consumed
execute if data storage gosh_enemy:work receipts[0] run function gosh_enemy:internal/field/receipt
execute if data storage gosh_enemy:work out{ok:1b} run return 0
function gosh_enemy:internal/counts
data modify storage gosh_enemy:work out.reason set value "cap_reached"
execute if score #conflict gosh.en.tmp matches 1 run return 0
execute if data storage gosh_enemy:work unit{required:1b} if score #reserve gosh.en.tmp matches ..0 run return 0
scoreboard players set #made gosh.en.tmp 0
scoreboard players set #found gosh.en.tmp 0
function gosh_enemy:internal/spawn/point
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work out.errors[0].reason
execute unless score #made gosh.en.tmp matches 1 run return 0
data modify storage gosh_enemy:work key set value {}
data modify storage gosh_enemy:work key.id set from storage gosh_enemy:work unit.id
data modify storage gosh_enemy:work key.slot set from storage gosh_enemy:work member.slot
data modify storage gosh_enemy:work key.required set from storage gosh_enemy:work member.required
data modify storage gosh_enemy:work key.member_id set from storage gosh_enemy:work member.member_id
data modify storage gosh_enemy:work s.consumed append from storage gosh_enemy:work key
function gosh_enemy:internal/commit
data modify storage gosh_enemy:work out.ok set value 1b
data modify storage gosh_enemy:work out.reason set value "spawned"
data modify storage gosh_enemy:work out.receipt set from storage gosh_enemy:work key
