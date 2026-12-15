execute store result score #id gosh.en.tmp run data get storage gosh_enemy:work scan[0].member_id
scoreboard players set #diff gosh.en.tmp 1
execute if score #id gosh.en.tmp = @s gosh.en.member run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work scan[0].UUID
execute if score #id gosh.en.tmp = @s gosh.en.member store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from entity @s UUID
execute if score #diff gosh.en.tmp matches 0 run function gosh_enemy:internal/entity/match
execute if score #diff gosh.en.tmp matches 1 run data modify storage gosh_enemy:work kept append from storage gosh_enemy:work scan[0]
data remove storage gosh_enemy:work scan[0]
execute if data storage gosh_enemy:work scan[0] run function gosh_enemy:internal/entity/member
