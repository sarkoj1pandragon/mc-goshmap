execute unless data storage gosh_interact:runtime info{state:"active"} run return 0
scoreboard players add #clock gosh.it.tmp 1
execute unless score #clock gosh.it.tmp matches 5.. run return 0
scoreboard players set #clock gosh.it.tmp 0
execute as @a[limit=1,gamemode=!spectator,nbt=!{Health:0f}] at @s if dimension minecraft:overworld run function gosh_interact:internal/player
