function gosh_enemy:internal/counts
data modify storage gosh_enemy:work out.deferred set value []
data modify storage gosh_enemy:work out.errors set value []
scoreboard players set #made gosh.en.tmp 0
scoreboard players set #found gosh.en.tmp 0
data modify storage gosh_enemy:work queue set from storage gosh_enemy:work z.points
data modify storage gosh_enemy:work z.points set value []
execute if data storage gosh_enemy:work queue[0] run function gosh_enemy:internal/spawn/next
execute store result storage gosh_enemy:work out.spawned int 1 run scoreboard players get #made gosh.en.tmp
execute if data storage gosh_enemy:work single if score #found gosh.en.tmp matches 0 run data modify storage gosh_enemy:work out set value {ok:0b,reason:"invalid_point"}
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.ok set value 0b
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.reason set from storage gosh_enemy:work out.errors[0].reason
execute if data storage gosh_enemy:work out.errors[0] run data modify storage gosh_enemy:work out.point_id set from storage gosh_enemy:work out.errors[0].point_id
execute if score #made gosh.en.tmp matches 1.. run data modify storage gosh_enemy:work s.cleared set value 0b
execute if score #made gosh.en.tmp matches 1.. run data modify storage gosh_enemy:work out.cleared set value 0b
execute if score #made gosh.en.tmp matches 1.. run function gosh_enemy:internal/put_zone
execute if score #made gosh.en.tmp matches 1.. run function gosh_enemy:internal/commit
