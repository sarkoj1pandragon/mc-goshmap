execute unless score @s gosh.en.rev = #combat gosh.en.rev run function gosh_enemy:internal/combat/refresh
execute if entity @s[tag=gosh.en.actor,scores={gosh.en.scene=3}] run function gosh_enemy:internal/sight/watch
execute if entity @s[tag=gosh.en.walk,scores={gosh.en.route=17..50}] run function gosh_enemy:internal/route/tick
# 只向通过本刻片区和轮次校验的正式增援开放追击。移动由 NPC 寻路负责。
execute if entity @s[tag=gosh.en.wave,tag=!gosh.en.hold,tag=!gosh.en.pursue,scores={gosh.en.scene=3}] run function gosh_enemy:internal/wave/advance
execute if entity @s[tag=gosh.en.hold] if score #clock gosh.en.tmp matches 0 run attribute @s minecraft:generic.movement_speed base set 0
execute if entity @s[tag=gosh.en.roam,tag=!gosh.en.pursue] if score #clock gosh.en.tmp matches 0 run function gosh_enemy:internal/spatial/leash
execute if entity @s[tag=gosh.en.guard,tag=!gosh.en.actor] run function gosh_enemy:internal/entity/health
execute if entity @s[tag=gosh.en.actor,tag=gosh.en.guard,tag=gosh.en.half] run function gosh_enemy:internal/entity/health
execute if entity @s[tag=gosh.en.actor,tag=!gosh.en.half] run function gosh_enemy:internal/entity/health
