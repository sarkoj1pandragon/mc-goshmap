# 不用 /data modify entity 重读整只 NPC 的 NBT，避免重置换弹或弹匣。
scoreboard players operation @s gosh.en.rev = #combat gosh.en.rev
execute if entity @s[tag=gosh.en.sentry] run function gosh_enemy:internal/sight/high
execute unless score @s gosh.en.kind matches 1..20 run function gosh_enemy:internal/combat/recover
data remove storage gosh_enemy:config weapon
execute if score @s gosh.en.kind matches 1 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-01
execute if score @s gosh.en.kind matches 2 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-02
execute if score @s gosh.en.kind matches 3 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-03
execute if score @s gosh.en.kind matches 4 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-04
execute if score @s gosh.en.kind matches 5 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-05
execute if score @s gosh.en.kind matches 6 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-06
execute if score @s gosh.en.kind matches 7 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-07
execute if score @s gosh.en.kind matches 8 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-08
execute if score @s gosh.en.kind matches 9 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-09
execute if score @s gosh.en.kind matches 10 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-10
execute if score @s gosh.en.kind matches 11 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-11
execute if score @s gosh.en.kind matches 12 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-12
execute if score @s gosh.en.kind matches 13 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-13
execute if score @s gosh.en.kind matches 14 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-14
execute if score @s gosh.en.kind matches 15 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.actors.RS-15
execute if score @s gosh.en.kind matches 16 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.tests.sentry
execute if score @s gosh.en.kind matches 17 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.tests.smg
execute if score @s gosh.en.kind matches 18 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.tests.heavy
execute if score @s gosh.en.kind matches 19 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.tests.lt
execute if score @s gosh.en.kind matches 20 run data modify storage gosh_enemy:config weapon set from storage gosh_enemy:config active.tests.boss
scoreboard players reset @s gosh.en.wait
scoreboard players set @s gosh.en.react 0
execute if data storage gosh_enemy:config weapon.reaction_ticks store result score @s gosh.en.react run data get storage gosh_enemy:config weapon.reaction_ticks
# 旧快照未提供换弹后等待时沿用原版随机延迟，避免残留旧分数。
scoreboard players set @s gosh.en.post -1
execute if data storage gosh_enemy:config weapon.post_reload_delay store result score @s gosh.en.post run data get storage gosh_enemy:config weapon.post_reload_delay 1
# 第一阶段留下的有效快照尚无枪械字段，保留模组默认值。
execute unless data storage gosh_enemy:config weapon.combat run return 0
execute store result score @s gosh.en.dmg run data get storage gosh_enemy:config weapon.combat.damage
execute store result score @s gosh.en.shot run data get storage gosh_enemy:config weapon.shot_interval
execute store result score @s gosh.en.burst run data get storage gosh_enemy:config weapon.burst_count
execute store result score @s gosh.en.delay run data get storage gosh_enemy:config weapon.burst_delay
execute store result score @s gosh.en.aim run data get storage gosh_enemy:config weapon.accuracy
execute store result score @s gosh.en.reload run data get storage gosh_enemy:config weapon.combat.reload
execute store result score @s gosh.en.pace run data get storage gosh_enemy:config weapon.combat.pace
data remove storage gosh_enemy:config weapon
