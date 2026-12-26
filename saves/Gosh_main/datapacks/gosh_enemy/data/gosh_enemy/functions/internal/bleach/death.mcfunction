# 晚到的旧尸体不能消耗新访问的名额。
execute store result score #bleachId gosh.en.tmp run data get storage gosh_enemy:state bleach.id
execute if data storage gosh_enemy:state bleach.id if score @s gosh.en.member = #bleachId gosh.en.tmp run data modify storage gosh_enemy:state bleach.start set value {dead:1b}
execute if data storage gosh_enemy:state bleach.start{dead:1b} if data storage gosh_enemy:state bleach.tickets run function gosh_enemy:internal/bleach/release
execute on passengers if entity @s[type=minecraft:marker,tag=gosh.en.watch] run kill @s
