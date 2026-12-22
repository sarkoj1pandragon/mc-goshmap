# 同一场景内稳定 ID 唯一，单点最多 32 名。多人使用顺序编号，首名在原坐标。
data modify storage gosh_spawn:work out set value {ok:0b,reason:"invalid_point"}
data modify storage gosh_spawn:work out.point_id set from storage gosh_spawn:work points[0].id
execute unless data storage gosh_spawn:work points[0].count run return 0
scoreboard players set #n gosh.sp.tmp 0
execute store result score #n gosh.sp.tmp run data get storage gosh_spawn:work points[0].count 1
execute unless score #n gosh.sp.tmp matches 1..32 run return 0
execute store result storage gosh_spawn:work cmp int 1 run scoreboard players get #n gosh.sp.tmp
execute store success score #diff gosh.sp.tmp run data modify storage gosh_spawn:work cmp set from storage gosh_spawn:work points[0].count
execute if score #diff gosh.sp.tmp matches 1 run return 0
execute if data storage gosh_spawn:work points[0].distance run function gosh_spawn:internal/config/custom_distance
execute if data storage gosh_spawn:work points[0].distance unless score #valid gosh.sp.tmp matches 1 run return 0
data modify storage gosh_spawn:work checking set from storage gosh_spawn:work points[0]
execute if data storage gosh_spawn:work checking{required:1b} run scoreboard players operation #must gosh.sp.tmp += #n gosh.sp.tmp
data modify storage gosh_spawn:work current_id set from storage gosh_spawn:work points[0].id
data remove storage gosh_spawn:work points[0]
data modify storage gosh_spawn:work duplicates set from storage gosh_spawn:work points
data modify storage gosh_spawn:work out set value {ok:1b}
execute if data storage gosh_spawn:work duplicates[0] run function gosh_spawn:internal/config/unique
execute if data storage gosh_spawn:work out{ok:1b} if data storage gosh_spawn:work points[0] run function gosh_spawn:internal/config/check
