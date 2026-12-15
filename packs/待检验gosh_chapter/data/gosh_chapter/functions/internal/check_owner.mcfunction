scoreboard players set #owner_match gosh.ch.tmp 0
execute unless entity @s[type=minecraft:player] run return 0
execute unless data storage gosh_chapter:state owner run return 0
execute store result score #ou0 gosh.ch.tmp run data get entity @s UUID[0]
execute store result score #ou1 gosh.ch.tmp run data get entity @s UUID[1]
execute store result score #ou2 gosh.ch.tmp run data get entity @s UUID[2]
execute store result score #ou3 gosh.ch.tmp run data get entity @s UUID[3]
execute store result score #ow0 gosh.ch.tmp run data get storage gosh_chapter:state owner[0]
execute store result score #ow1 gosh.ch.tmp run data get storage gosh_chapter:state owner[1]
execute store result score #ow2 gosh.ch.tmp run data get storage gosh_chapter:state owner[2]
execute store result score #ow3 gosh.ch.tmp run data get storage gosh_chapter:state owner[3]
execute if score #ou0 gosh.ch.tmp = #ow0 gosh.ch.tmp if score #ou1 gosh.ch.tmp = #ow1 gosh.ch.tmp if score #ou2 gosh.ch.tmp = #ow2 gosh.ch.tmp if score #ou3 gosh.ch.tmp = #ow3 gosh.ch.tmp run scoreboard players set #owner_match gosh.ch.tmp 1