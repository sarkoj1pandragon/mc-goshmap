# 停用时不接新业务，仍收尾已有成员的死亡和过期清理。
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} unless data storage gosh_enemy:runtime {info:{state:"standby"}} run return 0
execute store result score #eyeNow gosh.en.tmp run time query gametime
scoreboard players set #contact gosh.en.tmp 0
execute as @e[type=tacznpcs:npc,tag=gosh.en.owned] at @s run function gosh_enemy:internal/entity/watch
execute as @e[type=minecraft:marker,tag=gosh.en.watch] run function gosh_enemy:internal/entity/witness
execute unless data storage gosh_enemy:runtime {info:{state:"active"}} run return 0
# 本刻所有守卫沿用同一阶段。汇总目击后每个片区只走一次计时。
execute if data storage gosh_enemy:state field.alert run function gosh_enemy:internal/alert/tick
execute if data storage gosh_enemy:runtime ui as @a[scores={gosh_en=1..}] at @s run function gosh_enemy:internal/ui/click
scoreboard players add #clock gosh.en.tmp 1
execute if score #clock gosh.en.tmp matches 5.. run scoreboard players set #clock gosh.en.tmp 0
execute if score #clock gosh.en.tmp matches 0 run function gosh_enemy:internal/difficulty/refresh
execute if score #clock gosh.en.tmp matches 0 as @a at @s run function gosh_enemy:internal/spatial/edge
