execute unless data storage gosh_spawn:work boxes[0].min[2] run return 0
execute unless data storage gosh_spawn:work boxes[0].max[2] run return 0
execute if data storage gosh_spawn:work boxes[0].min[3] run return 0
execute if data storage gosh_spawn:work boxes[0].max[3] run return 0
execute store result score #min0 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].min[0] 1
execute unless score #min0 gosh.sp.tmp matches -29999984..29999984 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #min0 gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work boxes[0].min[0]
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute store result score #max0 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].max[0] 1
execute unless score #max0 gosh.sp.tmp matches -29999984..29999984 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #max0 gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work boxes[0].max[0]
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute store result score #min1 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].min[1] 1
execute unless score #min1 gosh.sp.tmp matches -64..320 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #min1 gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work boxes[0].min[1]
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute store result score #max1 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].max[1] 1
execute unless score #max1 gosh.sp.tmp matches -64..320 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #max1 gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work boxes[0].max[1]
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute store result score #min2 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].min[2] 1
execute unless score #min2 gosh.sp.tmp matches -29999984..29999984 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #min2 gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work boxes[0].min[2]
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute store result score #max2 gosh.sp.tmp run data get storage gosh_spawn:work boxes[0].max[2] 1
execute unless score #max2 gosh.sp.tmp matches -29999984..29999984 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #max2 gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work boxes[0].max[2]
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute unless score #min0 gosh.sp.tmp < #max0 gosh.sp.tmp run return 0
execute unless score #min1 gosh.sp.tmp < #max1 gosh.sp.tmp run return 0
execute unless score #min2 gosh.sp.tmp < #max2 gosh.sp.tmp run return 0
data remove storage gosh_spawn:work boxes[0]
execute unless data storage gosh_spawn:work boxes[0] run scoreboard players set #valid gosh.sp.tmp 1
execute if data storage gosh_spawn:work boxes[0] run function gosh_spawn:internal/settings/box
