data modify storage gosh_spawn:work item set value {}
data modify storage gosh_spawn:work item.point set from storage gosh_spawn:work point
execute store result storage gosh_spawn:work item.slot int 1 run scoreboard players get #index gosh.sp.tmp
scoreboard players set #used gosh.sp.tmp 0
data modify storage gosh_spawn:work receipts set from storage gosh_spawn:work scene.consumed
execute if data storage gosh_spawn:work receipts[0] run function gosh_spawn:internal/queue/receipt
execute if score #used gosh.sp.tmp matches 0 run data modify storage gosh_spawn:runtime pending append from storage gosh_spawn:work item
scoreboard players add #index gosh.sp.tmp 1
execute if score #index gosh.sp.tmp <= #size gosh.sp.tmp run function gosh_spawn:internal/queue/member
