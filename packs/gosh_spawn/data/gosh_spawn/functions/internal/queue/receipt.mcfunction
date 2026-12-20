data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work receipts[0].id
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work point.id
execute store result score #slot gosh.sp.tmp run data get storage gosh_spawn:work receipts[0].slot
execute if score #diff gosh.sp.tmp matches 0 if score #slot gosh.sp.tmp = #index gosh.sp.tmp run scoreboard players set #used gosh.sp.tmp 1
data remove storage gosh_spawn:work receipts[0]
execute if score #used gosh.sp.tmp matches 0 if data storage gosh_spawn:work receipts[0] run function gosh_spawn:internal/queue/receipt
