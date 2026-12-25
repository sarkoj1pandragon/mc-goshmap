execute store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.sight
execute if entity @s[tag=gosh.en.smoke] if data storage gosh_enemy:state tuning.actor_overrides.RS-01.sight store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-01.sight
execute if entity @s[tag=gosh.en.gate] if data storage gosh_enemy:state tuning.actor_overrides.RS-10.sight store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-10.sight
execute if entity @s[tag=gosh.en.patrol] store result score #radius gosh.en.tmp run data get storage gosh_enemy:config active.global.patrol_sight
execute if entity @s[tag=gosh.en.static] store result score #radius gosh.en.tmp run data get storage gosh_enemy:config active.actors.RS-05.sight
execute if entity @s[tag=gosh.en.spider] store result score #radius gosh.en.tmp run data get storage gosh_enemy:config active.actors.RS-06.sight
# 未过线的广告牌哨兵只检查近身范围，近身不会写过线标记。
execute if entity @s[tag=gosh.en.spider,tag=!gosh.en.crossed] run function gosh_enemy:internal/sight/close
execute unless score #radius gosh.en.tmp matches 1.. run return 0
execute if score #grid gosh.en.tmp matches 2 if score @s gosh.en.zone = #gridZone gosh.en.tmp if score @s gosh.en.round = #gridRound gosh.en.tmp if data storage gosh_enemy:state field.context{scene:"s2",zone:"2b"} run function gosh_enemy:internal/sight/dark
scoreboard players operation #steps gosh.en.tmp = #radius gosh.en.tmp
scoreboard players operation #steps gosh.en.tmp *= #two gosh.en.tmp
scoreboard players operation #steps gosh.en.tmp *= #two gosh.en.tmp
scoreboard players add #steps gosh.en.tmp 6
data modify storage gosh_enemy:work center set from entity @p[gamemode=!creative,gamemode=!spectator] Pos
function gosh_enemy:internal/spatial/distance
execute if score #inside gosh.en.tmp matches 1 anchored eyes facing entity @p[gamemode=!creative,gamemode=!spectator] eyes positioned ^ ^ ^ anchored feet run function gosh_enemy:internal/sight/ray
