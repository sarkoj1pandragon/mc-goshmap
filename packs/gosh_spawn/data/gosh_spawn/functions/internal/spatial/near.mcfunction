function gosh_spawn:internal/settings/effective
data modify storage gosh_spawn:work center set from storage gosh_spawn:work point.pos
execute store result score #radius gosh.sp.tmp run data get storage gosh_spawn:work effective.distance
function gosh_spawn:internal/spatial/distance
