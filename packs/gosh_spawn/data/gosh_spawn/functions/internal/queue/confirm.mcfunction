execute unless data storage gosh_spawn:work res.receipt.id run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work point.id
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work res.receipt.id
execute if score #diff gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work queue[0].slot
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work res.receipt.slot
execute if score #diff gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work scene.consumed append from storage gosh_spawn:work res.receipt
function gosh_spawn:internal/save
scoreboard players set #done gosh.sp.tmp 1
execute if data storage gosh_spawn:work res{reason:"spawned"} run scoreboard players add #made gosh.sp.tmp 1
