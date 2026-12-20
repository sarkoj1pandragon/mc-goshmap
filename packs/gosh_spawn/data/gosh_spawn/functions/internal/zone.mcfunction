data remove storage gosh_spawn:work z
execute if data storage gosh_spawn:work req{zone:"1a"} run data modify storage gosh_spawn:work z set from storage gosh_spawn:runtime zones."1a"
execute if data storage gosh_spawn:work req{zone:"1b"} run data modify storage gosh_spawn:work z set from storage gosh_spawn:runtime zones."1b"
execute if data storage gosh_spawn:work req{zone:"2a"} run data modify storage gosh_spawn:work z set from storage gosh_spawn:runtime zones."2a"
execute if data storage gosh_spawn:work req{zone:"2b"} run data modify storage gosh_spawn:work z set from storage gosh_spawn:runtime zones."2b"
execute unless data storage gosh_spawn:work z run return 0
data modify storage gosh_spawn:work target set value {}
data modify storage gosh_spawn:work target.zone set from storage gosh_spawn:work z.zone
function gosh_spawn:internal/settings/find
execute if data storage gosh_spawn:work found.bounds run data modify storage gosh_spawn:work z.bounds set from storage gosh_spawn:work found.bounds
data modify storage gosh_spawn:work z.distance set from storage gosh_spawn:runtime defaults.distance
data modify storage gosh_spawn:work z.source set value "default"
execute if data storage gosh_spawn:state distance run data modify storage gosh_spawn:work z.distance set from storage gosh_spawn:state distance
execute if data storage gosh_spawn:work found.distance run data modify storage gosh_spawn:work z.distance set from storage gosh_spawn:work found.distance
execute if data storage gosh_spawn:work found.distance run data modify storage gosh_spawn:work z.source set value "zone"
