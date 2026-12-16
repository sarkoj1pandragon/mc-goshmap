# 仅在轮次真正推进后生效，先于读取本轮待刷片区。pause 1b 待停用，2b 已停用。
execute if data storage gosh_enemy:work s.zones.main.points[{pause:1b}] run data modify storage gosh_enemy:work s.zones.main.points[{pause:1b}].pause set value 2b
execute if data storage gosh_enemy:work s.zones.upper.points[{pause:1b}] run data modify storage gosh_enemy:work s.zones.upper.points[{pause:1b}].pause set value 2b
execute if data storage gosh_enemy:work s.zones.lower.points[{pause:1b}] run data modify storage gosh_enemy:work s.zones.lower.points[{pause:1b}].pause set value 2b
execute if data storage gosh_enemy:work s.zones."1a".points[{pause:1b}] run data modify storage gosh_enemy:work s.zones."1a".points[{pause:1b}].pause set value 2b
execute if data storage gosh_enemy:work s.zones."1b".points[{pause:1b}] run data modify storage gosh_enemy:work s.zones."1b".points[{pause:1b}].pause set value 2b
