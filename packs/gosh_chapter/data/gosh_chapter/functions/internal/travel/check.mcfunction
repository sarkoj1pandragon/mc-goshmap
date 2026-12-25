data modify storage gosh_chapter:work rider set from entity @s UUID
execute store success score #diff gosh.ch.tmp run data modify storage gosh_chapter:work rider set from storage gosh_chapter:runtime drive.owner
execute if score #diff gosh.ch.tmp matches 1 run return 0
execute unless score @s gosh.ch.death = #carDeath gosh.ch.tmp run return 0
execute unless score @s gosh.ch.leave = #carLeave gosh.ch.tmp run return 0
execute store result score #carOp gosh.ch.tmp run data get storage gosh_chapter:state run.visits.s1.op
execute unless score #carOp gosh.ch.tmp = #departureOp gosh.ch.tmp run return 0
function gosh_chapter:internal/event/verify
execute unless data storage gosh_chapter:work proof{ok:1b} run return 0
scoreboard players set #driving gosh.ch.tmp 1
scoreboard players remove #drive gosh.ch.tmp 1
execute if score #drive gosh.ch.tmp matches 40 run title @s actionbar {"text":"前往货仓 · 2","color":"gold"}
execute if score #drive gosh.ch.tmp matches 20 run title @s actionbar {"text":"前往货仓 · 1","color":"gold"}
execute if score #drive gosh.ch.tmp matches 1.. run return 0
scoreboard players set #arrived gosh.ch.tmp 0
function gosh_chapter:internal/travel/finish
execute if score #arrived gosh.ch.tmp matches 0 run tellraw @s {"text":"货仓落点或服务尚未就绪。已保留 CP-20，请稍后再试。","color":"yellow"}
function gosh_chapter:internal/travel/clear
