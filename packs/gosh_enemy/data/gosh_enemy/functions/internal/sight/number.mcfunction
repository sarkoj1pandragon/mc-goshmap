scoreboard players set #valid gosh.en.tmp 0
execute store result score #v gosh.en.tmp run data get storage gosh_enemy:work req.distance 1
execute unless score #v gosh.en.tmp matches 1..128 run return 0
execute store result storage gosh_enemy:work cmp int 1 run scoreboard players get #v gosh.en.tmp
execute store success score #diff gosh.en.tmp run data modify storage gosh_enemy:work cmp set from storage gosh_enemy:work req.distance
execute if score #diff gosh.en.tmp matches 0 run scoreboard players set #valid gosh.en.tmp 1
