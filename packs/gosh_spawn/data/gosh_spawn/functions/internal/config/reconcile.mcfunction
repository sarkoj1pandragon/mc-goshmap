execute store result score #seen gosh.sp.tmp run data get storage gosh_spawn:work external.context.round
execute store result score #saved gosh.sp.tmp run data get storage gosh_spawn:work scene.round
execute if score #seen gosh.sp.tmp < #saved gosh.sp.tmp run return 0
data modify storage gosh_spawn:work scene.round set from storage gosh_spawn:work external.context.round
data modify storage gosh_spawn:work scene.clear_epoch set from storage gosh_spawn:work external.context.clear_epoch
