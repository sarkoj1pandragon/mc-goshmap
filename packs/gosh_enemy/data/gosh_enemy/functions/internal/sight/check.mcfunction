execute store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.sight
execute if entity @s[tag=gosh.en.smoke] if data storage gosh_enemy:state tuning.actor_overrides.RS-01.sight store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-01.sight
execute if entity @s[tag=gosh.en.gate] if data storage gosh_enemy:state tuning.actor_overrides.RS-10.sight store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-10.sight
execute if entity @s[tag=gosh.en.patrol] run scoreboard players set #radius gosh.en.tmp 8
execute if entity @s[tag=gosh.en.static] run scoreboard players set #radius gosh.en.tmp 32
execute if entity @s[tag=gosh.en.spider] run scoreboard players set #radius gosh.en.tmp 64
scoreboard players operation #steps gosh.en.tmp = #radius gosh.en.tmp
scoreboard players operation #steps gosh.en.tmp *= #two gosh.en.tmp
scoreboard players operation #steps gosh.en.tmp *= #two gosh.en.tmp
scoreboard players add #steps gosh.en.tmp 6
data modify storage gosh_enemy:work center set from entity @p[gamemode=!creative,gamemode=!spectator] Pos
function gosh_enemy:internal/spatial/distance
execute if score #inside gosh.en.tmp matches 1 anchored eyes facing entity @p[gamemode=!creative,gamemode=!spectator] eyes positioned ^ ^ ^ anchored feet run function gosh_enemy:internal/sight/ray
