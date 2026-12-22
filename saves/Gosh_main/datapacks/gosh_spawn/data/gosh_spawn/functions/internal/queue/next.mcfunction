data modify storage gosh_spawn:work point set from storage gosh_spawn:work queue[0].point
scoreboard players set #inside gosh.sp.tmp 1
# spatial/scan already checked the stair gate. Include pending queues from older rounds.
execute if data storage gosh_spawn:work z{mode:"distance"} unless data storage gosh_spawn:work point{id:"s1b_sort_catwalk"} run function gosh_spawn:internal/spatial/near
scoreboard players set #done gosh.sp.tmp 0
execute if score #inside gosh.sp.tmp matches 1 run function gosh_spawn:internal/queue/spawn
execute if score #done gosh.sp.tmp matches 0 run data modify storage gosh_spawn:work remaining append from storage gosh_spawn:work queue[0]
data remove storage gosh_spawn:work queue[0]
execute if data storage gosh_spawn:work queue[0] run function gosh_spawn:internal/queue/next
