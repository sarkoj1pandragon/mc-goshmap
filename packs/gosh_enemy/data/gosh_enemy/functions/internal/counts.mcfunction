# 只保留在册成员。选择器只参与 alive，绝不参与 occupied。
execute store result score #total gosh.en.tmp run data get storage gosh_enemy:work s.members
scoreboard players set #normal gosh.en.tmp 0
execute store result score #normal gosh.en.tmp if data storage gosh_enemy:work s.members[{source:"point"}]
scoreboard players set #reserve gosh.en.tmp 0
scoreboard players set #must gosh.en.tmp 0
data modify storage gosh_enemy:work required set value []
data modify storage gosh_enemy:work required append from storage gosh_enemy:work s.zones.main.points[{required:1b}]
data modify storage gosh_enemy:work required append from storage gosh_enemy:work s.zones.upper.points[{required:1b}]
data modify storage gosh_enemy:work required append from storage gosh_enemy:work s.zones.lower.points[{required:1b}]
data modify storage gosh_enemy:work required append from storage gosh_enemy:work s.zones."1a".points[{required:1b}]
data modify storage gosh_enemy:work required append from storage gosh_enemy:work s.zones."1b".points[{required:1b}]
data remove storage gosh_enemy:work required[{pause:2b}]
execute store result score #must gosh.en.tmp run data get storage gosh_enemy:work required
execute if data storage gosh_enemy:work required[0] run function gosh_enemy:internal/reserve
data modify storage gosh_enemy:work limits set from storage gosh_enemy:state tuning
function gosh_enemy:internal/capacity
