execute unless score @s gosh.en.rev = #combat gosh.en.rev run function gosh_enemy:internal/combat/refresh
execute if entity @s[tag=gosh.en.actor,scores={gosh.en.scene=3}] run function gosh_enemy:internal/sight/watch
execute if entity @s[tag=gosh.en.walk,scores={gosh.en.route=17..50}] run function gosh_enemy:internal/route/tick
execute if entity @s[tag=gosh.en.wave,scores={gosh.en.scene=3,gosh.en.order=1..}] if data storage gosh_enemy:state field.context{scene:"s1",zone:"1a"} run function gosh_enemy:internal/wave/advance
execute if entity @s[tag=gosh.en.hold] if score #clock gosh.en.tmp matches 0 run attribute @s minecraft:generic.movement_speed base set 0
execute if entity @s[tag=gosh.en.roam] if score #clock gosh.en.tmp matches 0 run function gosh_enemy:internal/spatial/leash
execute if entity @s[tag=gosh.en.guard,tag=!gosh.en.actor] run function gosh_enemy:internal/entity/health
execute if entity @s[tag=gosh.en.actor,tag=gosh.en.guard,tag=gosh.en.half] run function gosh_enemy:internal/entity/health
execute if entity @s[tag=gosh.en.actor,tag=!gosh.en.half] run function gosh_enemy:internal/entity/health
