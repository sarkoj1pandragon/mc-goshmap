scoreboard players set #close gosh.en.tmp 0
execute if data storage gosh_enemy:config active.actors.RS-06.close_sight store result score #close gosh.en.tmp run data get storage gosh_enemy:config active.actors.RS-06.close_sight
scoreboard players operation #radius gosh.en.tmp < #close gosh.en.tmp
