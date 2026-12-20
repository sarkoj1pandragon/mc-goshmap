# 只限制主动发现。首次过线后本实体永久放行，退回公路不重新隐身。
execute unless data storage gosh_enemy:state field.watch_z run return 0
execute store result score #line gosh.en.tmp run data get storage gosh_enemy:state field.watch_z 1
execute store result score #player_z gosh.en.tmp run data get entity @p[gamemode=!creative,gamemode=!spectator] Pos[2] 1
execute if score #player_z gosh.en.tmp < #line gosh.en.tmp run tag @s add gosh.en.crossed
