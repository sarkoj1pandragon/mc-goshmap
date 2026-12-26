execute if data entity @s {Tags:["gosh.en.bleach"]} run function gosh_enemy:internal/bleach/death
execute if data entity @s {Tags:["gosh.en.bleach"]} run return 0
function gosh_enemy:internal/entity/context
execute if score #current gosh.en.tmp matches 1 run data modify storage gosh_enemy:work fact set value "death"
execute if score #current gosh.en.tmp matches 1 run function gosh_enemy:internal/entity/lookup
execute on passengers if entity @s[type=minecraft:marker,tag=gosh.en.watch] run kill @s
