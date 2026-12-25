function gosh_enemy:internal/field/context
execute unless data storage gosh_enemy:work out{ok:1b} run return 0
data modify storage gosh_enemy:work out set value {ok:0b,reason:"no_player"}
execute unless entity @s[type=minecraft:player] run return 0
execute unless data entity @s {Dimension:"minecraft:overworld"} run return 0
data modify storage gosh_enemy:work out set value {ok:1b,alive:0,observers:[]}
execute store result score #eyeNow gosh.en.tmp run time query gametime
scoreboard players set #eyeLive gosh.en.tmp 0
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned,scores={gosh.en.scene=3,gosh.en.member=1..}] if score @s gosh.en.zone = #zone gosh.en.tmp if score @s gosh.en.round = #round gosh.en.tmp if score @s gosh.en.epoch = #epoch gosh.en.tmp at @s run function gosh_enemy:internal/field/observer
execute store result storage gosh_enemy:work out.alive int 1 run scoreboard players get #eyeLive gosh.en.tmp
