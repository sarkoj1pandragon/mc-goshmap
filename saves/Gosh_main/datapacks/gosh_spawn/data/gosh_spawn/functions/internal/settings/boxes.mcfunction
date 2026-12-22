scoreboard players set #valid gosh.sp.tmp 0
execute unless data storage gosh_spawn:work req.bounds[0] run return 0
execute if data storage gosh_spawn:work req.bounds[16] run return 0
data modify storage gosh_spawn:work boxes set from storage gosh_spawn:work req.bounds
function gosh_spawn:internal/settings/box
