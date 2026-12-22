scoreboard players set #valid gosh.sp.tmp 0
execute store result score #v gosh.sp.tmp run data get storage gosh_spawn:work req.distance 1
execute unless score #v gosh.sp.tmp matches 1..512 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #v gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work req.distance
execute if score #diff gosh.sp.tmp matches 0 run scoreboard players set #valid gosh.sp.tmp 1
