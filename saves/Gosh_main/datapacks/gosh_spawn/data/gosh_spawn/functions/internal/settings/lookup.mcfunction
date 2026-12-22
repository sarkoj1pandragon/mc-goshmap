data remove storage gosh_spawn:work point
data modify storage gosh_spawn:work points set from storage gosh_spawn:work z.points
execute if data storage gosh_spawn:work points[0] run function gosh_spawn:internal/settings/lookup_next
