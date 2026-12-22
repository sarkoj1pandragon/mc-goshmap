execute store result score #gunId gosh.en.tmp run data get storage gosh_enemy:config roster[0].member_id
scoreboard players set #gunDiff gosh.en.tmp 1
execute if score #gunId gosh.en.tmp = @s gosh.en.member if data storage gosh_enemy:config roster[0].UUID run data modify storage gosh_enemy:config uuid set from storage gosh_enemy:config roster[0].UUID
execute if score #gunId gosh.en.tmp = @s gosh.en.member if data storage gosh_enemy:config roster[0].UUID store success score #gunDiff gosh.en.tmp run data modify storage gosh_enemy:config uuid set from entity @s UUID
execute if score #gunDiff gosh.en.tmp matches 0 run data modify storage gosh_enemy:config identity set from storage gosh_enemy:config roster[0]
execute if score #gunDiff gosh.en.tmp matches 0 run function gosh_enemy:internal/combat/bind
execute if score #gunDiff gosh.en.tmp matches 0 run return 0
data remove storage gosh_enemy:config roster[0]
execute if data storage gosh_enemy:config roster[0] run function gosh_enemy:internal/combat/find
