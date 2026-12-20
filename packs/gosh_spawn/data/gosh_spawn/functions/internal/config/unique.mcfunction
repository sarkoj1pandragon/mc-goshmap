data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work current_id
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work duplicates[0].id
execute if score #diff gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work out set value {ok:0b,reason:"duplicate_id"}
execute if score #diff gosh.sp.tmp matches 0 run return 0
data remove storage gosh_spawn:work duplicates[0]
execute if data storage gosh_spawn:work duplicates[0] run function gosh_spawn:internal/config/unique
