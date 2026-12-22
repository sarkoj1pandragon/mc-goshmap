data modify storage gosh_spawn:work target set value {}
data modify storage gosh_spawn:work target.zone set from storage gosh_spawn:work z.zone
data modify storage gosh_spawn:work target.point_id set from storage gosh_spawn:work point.id
function gosh_spawn:internal/settings/find
data modify storage gosh_spawn:work effective set value {}
data modify storage gosh_spawn:work effective.distance set from storage gosh_spawn:work z.distance
data modify storage gosh_spawn:work effective.source set from storage gosh_spawn:work z.source
execute if data storage gosh_spawn:work point.distance run data modify storage gosh_spawn:work effective.distance set from storage gosh_spawn:work point.distance
execute if data storage gosh_spawn:work point.distance run data modify storage gosh_spawn:work effective.source set value "file"
execute if data storage gosh_spawn:work found.distance run data modify storage gosh_spawn:work effective.distance set from storage gosh_spawn:work found.distance
execute if data storage gosh_spawn:work found.distance run data modify storage gosh_spawn:work effective.source set value "point"
