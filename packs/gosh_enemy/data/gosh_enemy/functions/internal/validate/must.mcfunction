data modify storage gosh_enemy:work unit set from storage gosh_enemy:work list[0]
data remove storage gosh_enemy:work list[0]
data modify storage gosh_enemy:work req.zone set from storage gosh_enemy:work unit.zone
data modify storage gosh_enemy:work unit.id set from storage gosh_enemy:work unit.point_id
data remove storage gosh_enemy:work spec
data modify storage gosh_enemy:work fail set value "missing_required"
scoreboard players set #found gosh.en.tmp 0
data modify storage gosh_enemy:work candidates set value []
execute if data storage gosh_enemy:work unit{zone:"main"} run data modify storage gosh_enemy:work candidates append from storage gosh_enemy:work s.zones.main.points[{required:1b}]
execute if data storage gosh_enemy:work unit{zone:"upper"} run data modify storage gosh_enemy:work candidates append from storage gosh_enemy:work s.zones.upper.points[{required:1b}]
execute if data storage gosh_enemy:work unit{zone:"lower"} run data modify storage gosh_enemy:work candidates append from storage gosh_enemy:work s.zones.lower.points[{required:1b}]
execute if data storage gosh_enemy:work unit{zone:"1a"} run data modify storage gosh_enemy:work candidates append from storage gosh_enemy:work s.zones."1a".points[{required:1b}]
execute if data storage gosh_enemy:work unit{zone:"1b"} run data modify storage gosh_enemy:work candidates append from storage gosh_enemy:work s.zones."1b".points[{required:1b}]
data remove storage gosh_enemy:work candidates[{pause:2b}]
execute if data storage gosh_enemy:work candidates[0] run function gosh_enemy:internal/validate/find
execute if score #found gosh.en.tmp matches 0 run function gosh_enemy:internal/error
execute if data storage gosh_enemy:work list[0] run function gosh_enemy:internal/validate/must
