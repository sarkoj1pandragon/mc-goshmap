data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work points[0].id
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req.point_id
execute if score #diff gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work point set from storage gosh_spawn:work points[0]
data remove storage gosh_spawn:work points[0]
execute unless data storage gosh_spawn:work point if data storage gosh_spawn:work points[0] run function gosh_spawn:internal/settings/lookup_next
