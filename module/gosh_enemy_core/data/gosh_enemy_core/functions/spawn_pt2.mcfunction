# gosh_enemy_core:spawn_pt2 —— 生成点 2 刷一队（由 engine 调用，执行位置=该 marker）
execute if entity @e[type=minecraft:marker,tag=gosh.pt2,tag=gosh.team_sentry,limit=1,distance=..2] run function gosh_enemy_core:squad_sentry
execute if entity @e[type=minecraft:marker,tag=gosh.pt2,tag=gosh.team_heavy,limit=1,distance=..2] run function gosh_enemy_core:squad_heavy
execute if entity @e[type=minecraft:marker,tag=gosh.pt2,tag=gosh.team_lt,limit=1,distance=..2] run function gosh_enemy_core:squad_lt
execute if entity @e[type=minecraft:marker,tag=gosh.pt2,tag=gosh.team_boss,limit=1,distance=..2] run function gosh_enemy_core:squad_boss
execute if entity @e[type=minecraft:marker,tag=gosh.pt2,tag=gosh.team_mixed,limit=1,distance=..2] run function gosh_enemy_core:squad_mixed

# 给本队成员打上点位标签，用于「本点位是否还有活人」判断
tag @e[type=tacznpcs:npc,tag=gosh.fresh,distance=..10,limit=4] add gosh.squad_pt2
tag @e[type=tacznpcs:npc,tag=gosh.fresh] remove gosh.fresh
# Reserve this squad's four slots for the remaining spawn points in this scan.
scoreboard players add gosh_count gosh.count 4
