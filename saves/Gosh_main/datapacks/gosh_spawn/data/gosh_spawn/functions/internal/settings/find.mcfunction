data remove storage gosh_spawn:work found
data modify storage gosh_spawn:work kept set value []
data modify storage gosh_spawn:work list set from storage gosh_spawn:state overrides
execute if data storage gosh_spawn:work list[0] run function gosh_spawn:internal/settings/next
