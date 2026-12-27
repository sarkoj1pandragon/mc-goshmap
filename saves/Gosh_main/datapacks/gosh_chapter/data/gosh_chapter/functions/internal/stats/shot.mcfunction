execute unless data storage gosh_chapter:work gun{ammo:0} unless data storage gosh_chapter:work gun{ammo:1} run return 0
data modify storage gosh_chapter:runtime gun_stats set value 1b
execute store result score #shots gosh.ch.tmp run data get storage gosh_chapter:state run.shots
execute store result storage gosh_chapter:state run.shots int 1 run scoreboard players add #shots gosh.ch.tmp 1
execute if data storage gosh_chapter:work gun{ammo:1} store result score #ammo gosh.ch.tmp run data get storage gosh_chapter:state run.ammo_used
execute if data storage gosh_chapter:work gun{ammo:1} store result storage gosh_chapter:state run.ammo_used int 1 run scoreboard players add #ammo gosh.ch.tmp 1
data modify storage gosh_protocol:call result.ok set value 1b
