scoreboard players operation #action gosh.hub.tmp = @s gosh_hub
scoreboard players reset @s gosh_hub
scoreboard players set #valid gosh.hub.tmp 0
execute if entity @s[gamemode=creative] run scoreboard players set #valid gosh.hub.tmp 1
execute if entity @e[type=minecraft:marker,tag=gosh.hub.origin,distance=..20] run scoreboard players set #valid gosh.hub.tmp 1
execute if score #valid gosh.hub.tmp matches 0 run tellraw @s {"text":"请在起始小屋内操作开局终端。","color":"gray"}
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 10 run function gosh_hub:internal/lobby/menu
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 11 run scoreboard players set #req_diff gosh.hub.tmp 1
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 11 run function gosh_hub:internal/lobby/set_difficulty
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 12 run scoreboard players set #req_diff gosh.hub.tmp 2
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 12 run function gosh_hub:internal/lobby/set_difficulty
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 13 run scoreboard players set #req_diff gosh.hub.tmp 3
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 13 run function gosh_hub:internal/lobby/set_difficulty
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 20 run function gosh_hub:internal/lobby/guide
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 30 run function gosh_hub:internal/lobby/start_chapter
execute if score #valid gosh.hub.tmp matches 1 if score #action gosh.hub.tmp matches 31 run function gosh_hub:internal/lobby/start_panel
