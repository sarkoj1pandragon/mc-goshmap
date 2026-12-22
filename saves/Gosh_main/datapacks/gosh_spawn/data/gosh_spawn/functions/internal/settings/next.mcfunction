data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work list[0].target
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work target
execute if score #diff gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work found set from storage gosh_spawn:work list[0]
execute if score #diff gosh.sp.tmp matches 1 run data modify storage gosh_spawn:work kept append from storage gosh_spawn:work list[0]
data remove storage gosh_spawn:work list[0]
execute if data storage gosh_spawn:work list[0] run function gosh_spawn:internal/settings/next
