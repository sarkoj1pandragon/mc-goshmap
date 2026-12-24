execute unless entity @s[type=minecraft:player,gamemode=!spectator,nbt=!{Health:0f}] run return 0
execute store success score #saturation gosh.ch.tmp run effect give @s minecraft:saturation infinite 0 true
execute if score #saturation gosh.ch.tmp matches 1 run tag @s add gosh.ch.saturation
