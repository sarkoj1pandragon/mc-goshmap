execute unless score @s gosh.en.rev = #combat gosh.en.rev run function gosh_enemy:internal/combat/refresh
execute if entity @s[tag=gosh.en.sentry] run function gosh_enemy:internal/sight/watch
execute if entity @s[tag=gosh.en.hold] if score #clock gosh.en.tmp matches 0 run attribute @s minecraft:generic.movement_speed base set 0
execute if entity @s[tag=gosh.en.roam] if score #clock gosh.en.tmp matches 0 run function gosh_enemy:internal/spatial/leash
execute if entity @s[tag=gosh.en.guard,tag=!gosh.en.actor] run function gosh_enemy:internal/entity/health
execute if entity @s[tag=gosh.en.actor,tag=gosh.en.guard,tag=gosh.en.half] run function gosh_enemy:internal/entity/health
execute if entity @s[tag=gosh.en.actor,tag=!gosh.en.half] run function gosh_enemy:internal/entity/health
