data modify storage gosh_enemy:work here set value {rot:[0f,0f]}
execute if entity @s run data modify storage gosh_enemy:work here.rot set from entity @s Rotation
execute summon minecraft:marker run function gosh_enemy:internal/point/position
