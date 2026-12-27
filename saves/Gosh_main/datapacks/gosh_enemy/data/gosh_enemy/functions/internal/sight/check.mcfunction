execute store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.sight
execute if entity @s[tag=gosh.en.smoke] if data storage gosh_enemy:state tuning.actor_overrides.RS-01.sight store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-01.sight
execute if entity @s[tag=gosh.en.gate] if data storage gosh_enemy:state tuning.actor_overrides.RS-10.sight store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.actor_overrides.RS-10.sight
execute if entity @s[tag=gosh.en.patrol] store result score #radius gosh.en.tmp run data get storage gosh_enemy:config active.global.patrol_sight
# 先算普通警戒范围，再覆盖专属点位，最后处理过线和断电。
execute if data storage gosh_enemy:state field.alert store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.alert_sight
execute if entity @s[tag=gosh.en.high] unless data storage gosh_enemy:state field.alert store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.high_sight
execute if entity @s[tag=gosh.en.high] if data storage gosh_enemy:state field.alert store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.high_alert_sight
execute if entity @s[tag=gosh.en.ambush] store result score #radius gosh.en.tmp run data get storage gosh_enemy:state tuning.ambush_sight
execute if entity @s[tag=gosh.en.static] store result score #radius gosh.en.tmp run data get storage gosh_enemy:config active.actors.RS-05.sight
execute if entity @s[tag=gosh.en.spider] store result score #radius gosh.en.tmp run data get storage gosh_enemy:config active.actors.RS-06.sight
# RS-06 仅在常态且未过线时限近身。警戒临时放宽，真正的过线记录仍只由 crossing 写入。
execute if entity @s[tag=gosh.en.spider,tag=!gosh.en.crossed] unless data storage gosh_enemy:state field.alert run function gosh_enemy:internal/sight/close
execute unless score #radius gosh.en.tmp matches 1.. run return 0
execute if score #grid gosh.en.tmp matches 2 if score @s gosh.en.zone = #gridZone gosh.en.tmp if score @s gosh.en.round = #gridRound gosh.en.tmp if data storage gosh_enemy:state field.context{scene:"s2",zone:"2b"} run function gosh_enemy:internal/sight/dark
scoreboard players operation #steps gosh.en.tmp = #radius gosh.en.tmp
scoreboard players operation #steps gosh.en.tmp *= #two gosh.en.tmp
scoreboard players operation #steps gosh.en.tmp *= #two gosh.en.tmp
scoreboard players add #steps gosh.en.tmp 6
data modify storage gosh_enemy:work center set from entity @p[gamemode=!creative,gamemode=!spectator] Pos
function gosh_enemy:internal/spatial/distance
execute if score #inside gosh.en.tmp matches 1 anchored eyes facing entity @p[gamemode=!creative,gamemode=!spectator] eyes positioned ^ ^ ^ anchored feet run function gosh_enemy:internal/sight/ray
